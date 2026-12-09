Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832685;
	b=09ZdaA6efEgGbUpHmRpb/eKSTBa5NjM0OXXpIEl6cWLNS/c1q0HzTdPc527PJrWIW69+
	 aVGYR0ObKU8jqmINj5+RblYUwVk/Vy/prJcgVwA8gwr3+3AGxvDNY3sWyI4fxlGC+hZZ/
	 f/slfbv5YA/kMcbo+p6TSvS611J7wjT+3oCdhjFnm06g5h0cRvIxENK2eu2paWxc/F/mY
	 XfSjSuJ/cOWm6h6Ikm/Q5Qincu4X/yM2J6fZB9g+kMAe2gWY49xtiMoSpKbwkk7mk7uO1
	 QaPQeS3TAPEIkooSSmjNi1yIXTGonWZxO5PYomnDFT1fH39WXLrPYuvo4fZTpw0mSig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832685;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=QpTPWIFDJWHZLEJ6IzbuJnmTyg9Ukz4kGe7HPA+9CPQ=;
	b=QdPA6bGVk54FTdMP801kflunY97bMOkOaWs5b2cDYBFmRBKLJRHnFoq5VsHbOaOdxkMk
	 gvwqb99rORn/kHhpgrdCi1dWK7LxEBn3OozZbY/WNrgrLNpoO1U/oxCCaRY7Nh6CEj4C8
	 59/bD6DMYi/Qq1gUKFvrkh0whTisAgNF6nrLGCYDAP4D7O4ielBHHymTnh1ZSczSOgm65
	 NamFh3R7/FpbhzWhtLBxiCyaJ2M/ny9Sejh69wlW5FiFX2oJt1ucDZMLNgLz/P7qJcQuy
	 yTTFSo3wtEf54U7V1+u7a+2BkqWHIes6PDxnQA5UsWLXulCApD+4zieiqbt5iNdcPfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bf1DwM99;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A4AB606A336;
	Wed,  9 Dec 2026 16:11:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bf1DwM99
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4409C1F00A06;
	Wed,  9 Dec 2026 16:11:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796832685;
	bh=QpTPWIFDJWHZLEJ6IzbuJnmTyg9Ukz4kGe7HPA+9CPQ=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=Bf1DwM99A02+CsqJq+ChKQ4YBTV3K6tdi33TA1V0gSU8mrsN3Z9Kk+4lr83Z0lRPN
	 CA7SnTYNwMol3gwNdPmrPP5ECaOS1rzPQIuUbOgu7Mig2tHEiW8Hz4iB09QpsZd9Fs
	 ZHs2y9C1PoAIQW0RQPQ6ffleb7eU7mfPJIQv3b0IxjnkTluPiSz7lce1jrh0DFhh3G
	 Bp1asiTf9wjl6f0m9lcjuHhCuL3kJs0ahynXWRejj2WdzfY5eb3laVlykcBZEDGQ3+
	 4aKPtynJPS1GSbO6eqSemV5nF0mOtdzOw1QTvn8hZm+KRLrZxIRRMZ/3XrQr4bqxHW
	 L0eMTosFVNjSw==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 97ABEF40066;
	Wed,  9 Dec 2026 11:11:23 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Wed, 09 Dec 2026 11:11:23 -0500
X-ME-Sender: <xms:q30ZawvNJix6mimeodHRcy-F9XPInlf4rKXb2EagKIKcWoWCp1lcGg>
    <xme:q30Za4QDcBRs7XYiFVpfIgbzP5aJ0n7wT9gwMORKgQfP1jZSGX_mu42IAsj594G00
    UzfsntHfjeFMXTcAw_FvOgzTP2DTb-KNajNb-EmNhO0ebvt1z8RRqHA>
X-ME-Proxy-Cause: dmFkZTEDXVzBLVIniK4WlftlQjb/sn2iWYEIJmmeHwxTMeGiRa3pJCniOnTx0GoG3UN05o
    veJxT7bcetReTNRbWhGFOK+ZbTaeCKUnqTblRDZSc8mF1a78sx1xgFVFZOtubrw2v7o17V
    RZdDWoaOnxFUBBbjCUssFAem3D5GtTXYVJuEAO005aN1HBsDOJaMT2nalaBz0IJPWVROOD
    K4ZHJHhHbn5TrZHb3fiaMQ2y4XSOKnmomgAbrmOHYCOEN2XkWx22zL5KMKHEqYCLU4bklq
    gW0LgRsFOl2Gqdh+INSyjM5/AWASfrtbrNXvYBsX5FqGNkoQ2wS2dgvmN2BjTVe8Wvo/RU
    TvvvuE4Sm4X7bqQO3IGpF+WOBy2XX7yAj2RBpB6q/cdUaCWv7JSseyXuRPMs4cpHtroCvh
    qfBUit8uKcbcLO/27h/D5w25O1dASNzPacHkrY8FiO3jWCZIBly5hmFUFyYZvZjL0F8obX
    pi0cGZkBJapcZS9iH5D7f9lk5v9vPeiBOBR1fjcX7M5jyobhDKEIcBPWeOpVaRSJVjM3uB
    xf9J2ueoSbvVOtrnWOFAflTXuLaQczqTwJTXryXXByzQ4Yn3bGs2ssqb/5SqNxQABbcpP9
    aCk6Cgb+TjiWPCKjcamhNIaGjSiMCLMakRBio5lLH1aoOM4pRGXfHan0V1WQ
X-ME-Proxy: <xmx:q30Za6s4qAL6fWa_wX6WkCDwgO5yNX2OtjZGdpJoSmY3JMi5XGeBEQ>
    <xmx:q30ZayZZu6mOE_J3xyO3y0qMAm3OCl0so1m7khXBJVipl1XdlslFOQ>
    <xmx:q30Za5_k5tG0kRPKYC2B_KG-OabgwTK8c3fEDe8kLq7Tj65RGb4UDQ>
    <xmx:q30Zaya1-pS00cWA4DqBrdBCjbQFnvlz3vqJNcph5qbWFdQpWE-y9g>
    <xmx:q30Za3StdQMOS0PbnzaLKKzpGVIJLlzl1NK0BAb3mmOn--unr7ct9UR1>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 6510B780070; Wed,  9 Dec 2026 11:11:23 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A9LewrdhW5Ro
Date: Wed, 09 Dec 2026 11:11:03 -0500
From: "Chuck Lever" <cel@kernel.org>
To: koraynilay <koray.fra@gmail.com>, "Namjae Jeon" <linkinjeon@kernel.org>,
 "Hyunchul Lee" <hyc.lee@gmail.com>, "Paulo Alcantara" <pc@manguebit.org>,
 "Jonathan Corbet" <corbet@lwn.net>,
 "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Christian Brauner" <brauner@kernel.org>,
 "Amir Goldstein" <amir73il@gmail.com>, "Miklos Szeredi" <miklos@szeredi.hu>
Cc: "Eric Biggers" <ebiggers@kernel.org>, "Theodore Tso" <tytso@mit.edu>,
 "Jaegeuk Kim" <jaegeuk@kernel.org>, "Shuah Khan" <skhan@linuxfoundation.org>,
 "Randy Dunlap" <rdunlap@infradead.org>, "Jeff Layton" <jlayton@kernel.org>,
 "Jan Kara" <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>,
 "Darrick J. Wong" <djwong@kernel.org>,
 "Andrey Albershteyn" <aalbersh@kernel.org>,
 =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>,
 "Lauri Gates" <lauri.gates@gmail.com>,
 "Christoph Hellwig" <hch@infradead.org>, "Dave Chinner" <dgc@kernel.org>,
 linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org,
 linux-cifs@vger.kernel.org
Message-Id: <f55ec025-dad7-479c-8fe4-747a298d8906@app.fastmail.com>
In-Reply-To: <20261209143951.211723-1-koray.fra@gmail.com>
References: <20261209143951.211723-1-koray.fra@gmail.com>
Subject: Re: [PATCH v8 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Wed, Dec 9, 2026, at 9:39 AM, koraynilay wrote:

> (NOTE: the v8 and v7 changes are just copy-pasted from the individual
> patches, so please read them there)
>
> v8 changes:
> - use ~mask instead of ~FSX_FILEATTR_MASK in file_attr_to_fileattr() to
>   so it's masked against 64 bits intead of 32.
> - flag table: 
>   - improve legend, add RO/M which will be used for the future MAYSHARE
>     xflag;
>   - make legend normal text instead of a note;
>   - add note that any xflag may be writable when using masks, according
>     to filesystem capabilities;
>   - improve language and clarity of flag descriptions;
>   - re-order *INHERIT flags to be right above their normal counterparts,
>     mirroring PROJID;
> - improve language of [#rw0] note;
> - add nested bullet point list for what to do when adding xflag counterparts
>   of flags and mention also updating the fill_* helpers;
> - change "host namespace" to "initial user namespace" in -EINVAL cases;
> - punctuation fixes.
>
> v7 changes (fix sashiko reported issues [10]):
> - fix ecryptfs in the same way as overlayfs to avoid returning -EINVAL
>   on RMW no-ops. See v7 changes of the filesystem contract in the docs
>   commit for details.
> - allow VER0 < VER1 usizes, to match older behaviour that allowed VER0 <
>   PAGE_SIZE usizes (and VER1 < PAGE_SIZE);
> - fail on 0 rw_mask from userspace in file_attr_to_fileattr() instead of
>   later to avoid taking useless locks.
> - fix regression from v5 that would make masks filesystems clear PROJID
>   on converted RMW operations.
> - add FS_XFLAG_COMPR to cifs_fileattr_get();
> - correct commit message for fa->flags ntfs fix.
> - correct FILESTREAM description (it's settable also on files);
> - correct FS_EXTENT_FL ro/rw status for SETFLAGS;
> - improve PROJID note to also include fsx_projid, since that's the name
>   of the field for fsxattr;
> - add get_only_masks note on file_getattr() description;
> - improve wording and add flag table reference in description of how
>   filesystems can handle flags (the sentence under the fill_* helper
>   signatures);
> - improve locking description;
> - add detail of how file_[gs]etattr behave on missing ->fileattr_[gs]et();
> - add note to specify rw_mask == 0 behaviour in file_setattr() summary;
> - update filesystem contract to explain that ->fileattr_set() can
>   receive rw_mask == 0 because of RMW no-op, i.e. setting the flags
>   exactly as they are already set on the inode. (this is the change
>   related to the ecryptfs fix, because ecryptfs' vfs_fileattr_get returns
>   masks when running on masks filesystems, but a chattr -d on a file
>   without d (no-op) makes vfs set rw_mask == 0 during conversion, which
>   gets passed to ecryptfs' fileattr_set and then rejected by the inner
>   vfs_fileattr_set);
> - drop RVBs because of the changes.
>
> v6 changes (some also reported in each relevant patch for review
> convenience):
> - drop ",overlayfs" / ",ntfs" prefixes from patch subjects and change
>   "initial" to "VFS" in the vfs implementation patch subject;
> - move size macros move to the UAPI patch instead of the set_preserve()
>   patch;
> - put set_prepare() patch before set_preserve();
> - add set_preserve() explanatory comment;
> - move FSX_FSXATTR_SET_MASK addition from the projid patch to the vfs
>   implementation patch;
> - clean set_convert()'s first if;
> - restore fscrypt flags usage and add TODO to switch it to xflags;
> - move xflags_to_flags addition from the set_prepare() patch to the vfs
>   implementation patch;
> - move file_attr_to_fileattr call back to before path lookup in
>   file_setattr;
> - change `fa->fsx_projid > 0` to `fa->fsx_projid` in the projid patch;
> - clear masks in ovl_fileattr_get() in the vfs implementation patch,
>   reword get_only_masks commit message (as per [5]) and make the
>   get_only_masks comment clearer;
> - use fileattr_fsx_ok() in fileattr_has_fsx();
> - add comment to fileattr_has_fsx() on who should use it;
> - add value field column in flags table in docs and rename the attribute
>   column name from "Flag" to "Attribute";
> - improve some more doc language;
> - add Amir's Reviewed-by tags after the requested changes (thanks again!);
> - remove overlayfs bug report from cover letter (*should* be stale now);
> - review the xfstests.
>
> v5 changes:
> - split the v4 masks patch (3/7) into smaller patches, and separate
>   get_only_masks into the overlayfs fix patch;
> - move FSX_COMMON / FSX_RDONLY_MASK comments into the rename patch;
> - add FSX_EXTSIZE_MASK to the rename patch to avoid having to always OR
>   the two extsize macros in the later patches;
> - simplify file_attr_to_fileattr() with an early return when !use_masks;
> - fix mid-series ntfs regression by guarding the COMPR/ENCRYPT check
>   with fa->flags_valid (kept in xflags conversion patch, removed in the
>   masks conversion patch);
> - move NTFS_{RO,RW}_XFLAGS macros into the xflags conversion patch;
> - replace open-coded extsize/projid/cowextsize check with
>   fileattr_fsx_ok(), rename fileattr_has_invalid_fsx_masks() to
>   fileattr_fsx_masks_ok(), and build it on top of fileattr_fsx_ok() in the
>   masks conversion patch;
> - docs: merge the two flag tables (ordered BOTH, XFLAGS-only,
>   FLAGS-only, drop RESERVED/EOFBLOCKS, add single-fs notes and
>   descriptions);
> - docs: clarify {flags,fsx}_valid for get vs set;
> - docs: document get_only_masks's writable-counterpart requirement;
> - docs: add the Filesystem Contract for Masks section;
> - add patch comments for 2/12, 8/12, 9/12 and 10/12.
>
> v4 changes:
> - add patch 2/7 to shorten internal xflag macro names (FSX_*) and document
>   FSX_COMMON / FSX_RDONLY_MASK;
> - split ntfs conversion into flags->xflags (5/7) and masks support (6/7);
> - add use_masks and get_only_masks selectors to struct file_kattr, and clamp
>   FS_IOC_SETFLAGS in fileattr_set_convert() (as discussed in [9]);
> - rename fileattr_set_{rmw_to_mask,mask_to_rmw}() to
>   fileattr_set_{to,from}_masks();
> - reject rw_mask == 0 and clearing value attributes with non-zero values
>   with -EINVAL;
> - add FSX_FSXATTR_SET_MASK and clamp unmasked new_xflags in
>   fileattr_set_from_masks();
> - add fileattr_has_invalid_fsx_masks() and use it in ntfs_fileattr_set();
> - update docs per v3 review (focus on internals, reference man-pages,
>   VER0/VER1 phrasing);
> - dropped all Assisted-by tags and add LLM-usage explanation above.
>
> v3 changes:
> - refactor the big if/else in vfs_fileattr_set() to a
>   fileattr_set_convert() helper and simplify (hopefully?) its code;
> - drop fscrypt flags -> xflags patch and just use xflags_to_flags() in
>   vfs;
> - add FS_XFLAG_COMPR/ENCRYPT in a separate patch instead of in the ntfs
>   one ([6]);
> - move FILE_ATTR_SIZE_VER* variables from the uapi header to the
>   internal header ([7]);
> - rename AT_FILE_ATTR_MASKS to AT_FILEATTR_MASKS ([8]);
> - change "legacy" references to "rmw" references in both comments and
>   helper names ([8]);
> - add docs.
>
> v2 changes:
> - make fa_xflags_{rw,ro}_mask in struct file_attr __u64;
> - add AT_FILE_ATTR_MASKS to opt in to mask semantics instead of needing
>   unreliable heuristics on usize and mask values;
> - reject intermediate sizes between VER0 and VER1;
> - reject non-zero masks on SET without AT_FILE_ATTR_MASKS;
> - add patch 2/4 for fscrypt_prepare_setflags;
> - add xflags_to_flags() / flags_to_xflags() and
>   fileattr_set_{legacy_to_mask,mask_to_legacy}() to translate between
>   legacy RMW callers/filesystems and _mask callers/filesystems;
> - clamp fa->fsx_xflags to rw_user_mask in file_attr_to_fileattr();
> - update fileattr_set_prepare() to validate capabilities and projid
>   changes against rw_user_mask / xflags;
> - move the rw_mask == 0 early-return no-op from file_setattr() into
>   vfs_fileattr_set();
> - put FS_XFLAG_COMPR in FS_XFLAG_RDONLY_MASK only (keep FS_XFLAG_ENCRYPT
>   in both FS_XFLAG_COMMON and FS_XFLAG_RDONLY_MASK);
> - update ntfs_fileattr_set() to apply only bits selected in
>   fsx_xflags_rw_mask;

These posts are getting to be a nuisance.

The size of the change logs above suggest this series is not
ready to be merged, let alone reviewed.


> 2026-12-09 14:39 [PATCH v8 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
> 2026-12-08 17:45 [PATCH v7 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
> 2026-12-07 23:51 [PATCH v6 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
> 2026-12-05 14:23 [PATCH v5 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay

We have a standing policy on linux-nfs@ that states new series
versions should be posted at least 24 hours after the previous
version to avoid overloading our reviewers.

Each time your series is posted, it triggers a bunch of LLM
reviewing agents that consume tokens someone has to pay for.


> Documentation/filesystems/fileattr.rst | 496 +++++++++++++++++++++++++
> Documentation/filesystems/index.rst    |   1 +
> Documentation/filesystems/vfs.rst      |  20 +-
> fs/ecryptfs/inode.c                    |  13 +-
> fs/file_attr.c                         | 392 ++++++++++++++++---
> fs/ntfs/file.c                         |  98 ++---
> fs/overlayfs/copy_up.c                 |   2 +-
> fs/overlayfs/inode.c                   |   7 +-
> fs/smb/client/cifsfs.c                 |   4 +-
> include/linux/fileattr.h               | 136 ++++++-
> include/uapi/linux/fcntl.h             |   6 +
> include/uapi/linux/fs.h                |  38 +-
> 12 files changed, 1090 insertions(+), 123 deletions(-)
> create mode 100644 Documentation/filesystems/fileattr.rst

It's not clear to me why linux-nfs@ is Cc'd on this series. I
encourage you to trim your To: and Cc: list to include only
those who truly need to review the proposed changes.

Please be courteous.


-- 
Chuck Lever
