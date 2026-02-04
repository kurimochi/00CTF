// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {
    EnumerableSet
} from "@openzeppelin/contracts/utils/structs/EnumerableSet.sol";
import {IVerifier} from "./Verifier.sol";

contract VoidCTFScore {
    using EnumerableSet for EnumerableSet.UintSet;
    using EnumerableSet for EnumerableSet.Bytes32Set;

    struct Challenge {
        string name;
        string description;
        Genre genre;
        address author;
        uint256 points;
        uint8[32] flagHash;
    }
    enum Genre {
        Web,
        Crypto,
        Pwn,
        Reverse,
        Misc
    }
    mapping(uint256 => Challenge) public challs;
    uint256 private _challCounter;

    mapping(address => EnumerableSet.UintSet) private _solvedChalls;
    mapping(address => uint256) public scores;

    EnumerableSet.Bytes32Set private _usedProofHashs;

    event ChallengeAdded(uint256 indexed challId);
    event Solved(address indexed solver, uint256 indexed challId);

    IVerifier public verifier;
    constructor(address _verifier) {
        verifier = IVerifier(_verifier);
    }

    function getSolvedChalls(
        address user
    ) public view returns (uint256[] memory) {
        uint256 length = _solvedChalls[user].length();
        uint256[] memory solved = new uint256[](length);
        for (uint256 i = 0; i < length; i++) {
            solved[i] = _solvedChalls[user].at(i);
        }
        return solved;
    }

    function addChallenge(
        string calldata name,
        string calldata description,
        Genre genre,
        uint256 points,
        uint8[32] calldata flagHash
    ) public {
        challs[_challCounter] = Challenge(
            name,
            description,
            genre,
            msg.sender,
            points,
            flagHash
        );
        emit ChallengeAdded(_challCounter);
        _challCounter++;
    }

    function submitFlag(uint256 challId, bytes calldata proof) public {
        require(challId < _challCounter, "Challenge does not exist");
        require(
            !_solvedChalls[msg.sender].contains(challId),
            "Challenge already solved"
        );
        require(
            !_usedProofHashs.contains(keccak256(proof)),
            "Proof has already been used"
        );

        Challenge memory chall = challs[challId];
        require(chall.author != msg.sender, "Cannot solve your own challenge");

        bytes32[] memory publicInput = new bytes32[](chall.flagHash.length);
        for (uint8 i = 0; i < chall.flagHash.length; i++) {
            publicInput[i] = bytes32(uint256(chall.flagHash[i]));
        }
        require(verifier.verify(proof, publicInput), "Invalid proof");

        _solvedChalls[msg.sender].add(challId);
        scores[msg.sender] += chall.points;
        _usedProofHashs.add(keccak256(proof));

        emit Solved(msg.sender, challId);
    }
}
