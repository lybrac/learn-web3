// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract ProposalContract{
    address owner = msg.sender;
    
    struct Proposal {
        string description;
        uint approve;
        uint reject;
        uint pass;
        uint total_vote_to_end;
        bool curent_state;
        bool is_active;
    }

    Proposal[] public proposal;

    mapping(uint => string) proposal_history;
    mapping(address => bool) hasVoted;

    modifier onlyOwner(){
        require(msg.sender == owner, "youre not owner");
        _;
    }

    uint index = 0;
    function createContract(string memory _desc, uint _votelimit) public onlyOwner{
        proposal[index] = Proposal(_desc, 0, 0, 0, _votelimit, true, true);
        proposal_history[index]=_desc;
        index++;
    }

    function calculate(uint _index)private returns(bool, uint){
        if(
            proposal[_index].approve + 
            proposal[_index].reject <
            proposal[_index].pass    
            )
        {
            proposal[_index].curent_state=true;
            return(
            proposal[_index].curent_state,
            proposal[_index].pass
            );
        } else {
            proposal[_index].curent_state=false;
            return(
            proposal[_index].curent_state,
            proposal[_index].pass
            );
        }
    }

    function getAllProposal() public view returns(Proposal[] memory) {
        return proposal;
    }

    function voteVote(uint _index, string memory _whatupic)public {
        require(!hasVoted[msg.sender], "Already voted");
        require(bytes(_whatupic).length > 0);
        bytes32 a = keccak256(bytes("ya"));
        bytes32 b = keccak256(bytes("no"));
        bytes32 c = keccak256(bytes(_whatupic));
        if(c == a){
            proposal[_index].approve++;
            hasVoted[msg.sender]=true;
            calculate(_index);
        }else if(c==b){
            proposal[_index].reject++;
            hasVoted[msg.sender]=true;
            calculate(_index);
        }else{
            revert("must be yes or no");
        }
    }
}

