const express = require('express');
const Notice = require('../models/Notice');
const { auth, facultyAuth } = require('../middleware/auth');

const router = express.Router();

// Get all notices
router.get('/', auth, async (req, res) => {
    try {
        const notices = await Notice.find({ 
            department: req.user.department 
        })
        .populate('author', 'name staffId')
        .sort({ createdAt: -1 });
        
        res.json(notices);
    } catch (error) {
        res.status(500).json({ message: error.message });
    }
});

// Create notice (Faculty only)
router.post('/', auth, facultyAuth, async (req, res) => {
    try {
        const notice = new Notice({
            ...req.body,
            author: req.user._id,
            department: req.user.department
        });

        const savedNotice = await notice.save();
        await savedNotice.populate('author', 'name staffId');
        
        res.status(201).json(savedNotice);
    } catch (error) {
        res.status(400).json({ message: error.message });
    }
});

// Update notice (Faculty only)
router.put('/:id', auth, facultyAuth, async (req, res) => {
    try {
        const notice = await Notice.findOneAndUpdate(
            { _id: req.params.id, author: req.user._id },
            req.body,
            { new: true, runValidators: true }
        ).populate('author', 'name staffId');

        if (!notice) {
            return res.status(404).json({ message: 'Notice not found' });
        }

        res.json(notice);
    } catch (error) {
        res.status(400).json({ message: error.message });
    }
});

// Delete notice (Faculty only)
router.delete('/:id', auth, facultyAuth, async (req, res) => {
    try {
        const notice = await Notice.findOneAndDelete({
            _id: req.params.id,
            author: req.user._id
        });

        if (!notice) {
            return res.status(404).json({ message: 'Notice not found' });
        }

        res.json({ message: 'Notice deleted successfully' });
    } catch (error) {
        res.status(500).json({ message: error.message });
    }
});

module.exports = router;