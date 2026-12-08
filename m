Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751970;
	b=v32jPlMLd3dXzm+DgnfUVrlNNKHXo0C/irZuHVi+xE8ro/z0kqMLrjrLFt8vSlKUt/28
	 OXRdwoGjG6R8ubkUiebDqVylNoq43LGrIISTVfxDOnYBZKs/7GiNwV9KZlWBtgpkjjQVS
	 RT5c7o2CQqbcD9oYILLLUPM7KXK91xbclqkEo94L++VaLyf8k1W/HGoOi3EThF+8C2clD
	 ez5UlV+0kNxpz54pK/AzzzzychFt04GrfU/Xel4OxYFr2e0GU0j9Xgqzd8mcfgMcJ71BF
	 ZBalXgdolykkwlJJPwxaLDYwHbgkRkzBuh6SjZXKt5KL7LllHzCRUbBQPxNEZQawruw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eGqWubfkQa3DczP1oz4h6KGSx42egY9ah1iTFoGhKX8=;
	b=yKr/ZfU4RbHA97+5n2Mp9/LgUJannnPXrYwSFFjwW3W3qcWiLvfy/sUr1B1hrgNSP0mW
	 TxzrzD2L02SJtedqJLqle07wn5qw1lnEa2fKXOf0zFYLplzPXbXU34O5JffmTk6QxER1i
	 w7BdGoxM1/HWUQxYmQTDnKq0s3K2CbxbBsP72+iYxBIBxCY+5aJm3zuJ8hMKk2tNGYZQ3
	 7O/16oTkmy1rQpNt6X/UjhLoZ2FzxGSke0uegSG1xskJ90PA3bt8SBooIwwG5U0FjujaO
	 3u2Kl4tHy81K6efhvHLaHw0ng3+1ys0AXtj+msajR7UfcW7SVyn24HfzAD7h2j/cdMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=toYJBXgT;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E8E606A334
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 17:46:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23E8E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=toYJBXgT
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo64027f8f.0
        for <linux-nfs@vger.kernel.org>; Tue, 08 Dec 2026 09:46:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751968; x=1797356768; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eGqWubfkQa3DczP1oz4h6KGSx42egY9ah1iTFoGhKX8=;
        b=toYJBXgTAS/PqSAsIWgZUV9UOXJQP3IXFMSV+YQvIrfbexeBr7flJ1hLoIgkPf1Mg8
         DjFkXzzHqrztmLfzplUIMwe5bu42ztxxB2wi5xeN0oEMolOgtSumYP3uvJuue3BEQFYZ
         cbLbuO6T25uR9MBtNTEENvpAO9Gq5tR3oPjvRgsqsugN/gkouqE/Klzg6eaxNhmjFWBe
         RB/T8XspvVcWgBJ/xPP6/iQrP5ayVgjn+9MFuS8mHJhTAOU4qMYPVv2b7rCE111GGzD4
         Awsz36C5M6f3kfZHL3GYfyciU26HFVg7SQDs5WVn9zgUV0Q96larpP3HRdyQSEQxPk/G
         cZew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751968; x=1797356768;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eGqWubfkQa3DczP1oz4h6KGSx42egY9ah1iTFoGhKX8=;
        b=LFmZctkqtrQixynnE85wNJCLtNctzJFxt7z7WdsdNcnYaXN9a4cNP3JPssdIe9kF8p
         23tzXBouNHJ1wvOTxGoDEiEbTNIQfKdhA22VaxKL8gl22UwcUYkKbfGYu7Pbe2k9qoNu
         uIjkGwv1Cgkw0JboCNH9cshMxBWzzRQuo0L4pwBpvFV7vIOqs41jolmAGX/5gKKz4r3Y
         JPSnZR0RnQpf8oixWwA0jp5Vq+UnSRpzPX9SMd5qBSQ0zxcunAf618Z7vOWRAjBBw8jS
         VspvdDouan5hZyUnCm0Stfd+iB9sR5ZLxIxZ/CUx0htRSZqQmyOZZUF93OmY6shhWtDx
         IW1w==
X-Forwarded-Encrypted: i=1; AL+hErHLBpaprVuKN7VdDA1Xx96MxeU2f+6qk0ZHprQEM3kaz8dafLoka9Lro1+KucoOV6LtIq/7nf/5XMY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHil91JjU0O7XouZoFuPrYZMph70fdiDGURhULWU4ZtnULRR/DA
	SFKcyatTB1LkpuK66HRZKcbXhqlnlXL2l19yfIlK7iF9vA0lCYykrRMp
X-Gm-Gg: AZFdTZdCzM9uAf6edEao+sUzR1YKl3drmF8XTCGkf6Xc2NGyEV0hMZH/bGDfOBs4YuD
	//hcHzEvYpMhxTdgQYvu0KCLcUHg3vRL9aU7yvzUg5UIbMLNw8HPnFH+D0bFJmwGR/wpCeWwlWt
	/+2W9m8Pl2Kw+hOsnoAow3omgS1Kr4RcCDFWenWq0ILs/Biuae8El0FfnfBNU1xOJ3fs7ZRVSzU
	r8KfzzPG9/3NJ241Jq/Z63072ykjPKnn7nt23H5OEA0e6X78B0bMKihzyNLU3g0ccSSw+rpZ/Cd
	g0MkIOi1LEidfg1rjTBY+XOqnoFAiThM9pEMqJDHW9euHLVzBGj9B1V4UsK0ve9Aei8IWer6lHq
	Ouvd2rikQVvlMJTnn2d1VHwsGWucfuUYOuzUI4opjp6vVpqxMBKsAnhsbltRmaQVl53yB0gRjnU
	eZKc2bonz3AWJ0x5QKdXrx13hqG16YJrZceGHELE/ZuRwcubzygBWaTcOxqg7IDKIshb6bgL5r/
	FwALtMZNb1Jvl1vsixXRZqk2iQMwRcVcWl60ECIffL5Y47dCE5B/BnzBm1T5390GYP4yyO28Nyc
	mNspp1VOVImfnra/fGQOlvZq
X-Received: by 2002:a05:6000:454f:b0:492:b1c5:6db6 with SMTP id ffacd0b85a97d-4e04622f2abmr110304f8f.6.1796751968250;
        Tue, 08 Dec 2026 09:46:08 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm462977f8f.46.2026.12.08.09.46.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:46:07 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>
Cc: Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Lauri Gates <lauri.gates@gmail.com>,
	Christoph Hellwig <hch@infradead.org>,
	Dave Chinner <dgc@kernel.org>,
	linux-btrfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	ntfs@lists.linux.dev,
	linux-nfs@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	linux-cifs@vger.kernel.org,
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v7 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API
Date: Tue,  8 Dec 2026 18:45:45 +0100
Message-ID: <20261208174557.468649-1-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This is a follow up patch series stemmed from [1] and [2], splitting the
_mask change for the fileattr API into its own separate patch series.

The series extends the fileattr API with xflags masks by introducing:
- fa_xflags_{rw,ro}_mask fields to struct file_attr
- fsx_xflags_{rw,ro}_mask fields and has_masks / use_masks / get_only_masks
  selectors to struct file_kattr
- AT_FILEATTR_MASKS at_flag for file_[gs]etattr()

These masks have the following semantics:
- rw_mask:
  * for filesystems: advertise which xflags they support changing
  * for userspace: specify which xflags it wants to modify
- ro_mask:
  * for filesystems: advertise which xflags they support only reading
  * for userspace: ignored

This allows userspace to not have to do a RMW cycle when using the
file_[gs]etattr() syscalls, avoiding possible race conditions and
simplifying their usage.

The series also introduces the missing FS_XFLAG_PROJID flag so that
programs like chattr can leverage the new mask API. FS_XFLAG_PROJID is
kept out of the legacy FSX_FSXATTR_MASK and defined as part of the new
FSX_FILEATTR_MASK group of xflags that will be used moving forward for
any new xflag (like the one proposed in [2]).

In addition, FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT are added (as
FS_COMPR_FL and FS_ENCRYPT_FL counterparts) for fs/ntfs, which is
converted to the new mask API as an example. Old programs will also get
these new flags, which should be fine since xflags were made to be
expandable.

Documentation/filesystems/fileattr.rst explains how this API can be used
by both userspace and filesystems along with the various semantics (it
doesn't go into *too much* detail though, since that would mean writing
the code itself). The rendered page can be found at [4].

The series has been tested with custom xfstests [3] (generic/816-835,
xfs/611, xfs/673) across NTFS, ext4 (project quotas), XFS (project
quotas and extent size hints), Btrfs, and F2FS. The tests have now been
manually reviewed, rewritten where needed, and verified to pass.

To help me develop this patch series I used Gemini 4 (all models) in
antigravity-cli to audit the code, find edge-cases, propose possible
fixes, help draft and run the tests above and help with comments /
language / style.

Thanks,
koraynilay

(NOTE: the v7 changes are just copy-pasted from the individual patches,
so please read them there)

v7 changes (fix sashiko reported issues [10]):
- fix ecryptfs in the same way as overlayfs to avoid returning -EINVAL
  on RMW no-ops. See v7 changes of the filesystem contract in the docs
  commit for details.
- allow VER0 < VER1 usizes, to match older behaviour that allowed VER0 <
  PAGE_SIZE usizes (and VER1 < PAGE_SIZE);
- fail on 0 rw_mask from userspace in file_attr_to_fileattr() instead of
  later to avoid taking useless locks.
- fix regression from v5 that would make masks filesystems clear PROJID
  on converted RMW operations.
- add FS_XFLAG_COMPR to cifs_fileattr_get();
- correct commit message for fa->flags ntfs fix.
- correct FILESTREAM description (it's settable also on files);
- correct FS_EXTENT_FL ro/rw status for SETFLAGS;
- improve PROJID note to also include fsx_projid, since that's the name
  of the field for fsxattr;
- add get_only_masks note on file_getattr() description;
- improve wording and add flag table reference in description of how
  filesystems can handle flags (the sentence under the fill_* helper
  signatures);
- improve locking description;
- add detail of how file_[gs]etattr behave on missing ->fileattr_[gs]et();
- add note to specify rw_mask == 0 behaviour in file_setattr() summary;
- update filesystem contract to explain that ->fileattr_set() can
  receive rw_mask == 0 because of RMW no-op, i.e. setting the flags
  exactly as they are already set on the inode. (this is the change
  related to the ecryptfs fix, because ecryptfs' vfs_fileattr_get returns
  masks when running on masks filesystems, but a chattr -d on a file
  without d (no-op) makes vfs set rw_mask == 0 during conversion, which
  gets passed to ecryptfs' fileattr_set and then rejected by the inner
  vfs_fileattr_set);
- drop RVBs because of the changes.

v6 changes (some also reported in each relevant patch for review
convenience):
- drop ",overlayfs" / ",ntfs" prefixes from patch subjects and change
  "initial" to "VFS" in the vfs implementation patch subject;
- move size macros move to the UAPI patch instead of the set_preserve()
  patch;
- put set_prepare() patch before set_preserve();
- add set_preserve() explanatory comment;
- move FSX_FSXATTR_SET_MASK addition from the projid patch to the vfs
  implementation patch;
- clean set_convert()'s first if;
- restore fscrypt flags usage and add TODO to switch it to xflags;
- move xflags_to_flags addition from the set_prepare() patch to the vfs
  implementation patch;
- move file_attr_to_fileattr call back to before path lookup in
  file_setattr;
- change `fa->fsx_projid > 0` to `fa->fsx_projid` in the projid patch;
- clear masks in ovl_fileattr_get() in the vfs implementation patch,
  reword get_only_masks commit message (as per [5]) and make the
  get_only_masks comment clearer;
- use fileattr_fsx_ok() in fileattr_has_fsx();
- add comment to fileattr_has_fsx() on who should use it;
- add value field column in flags table in docs and rename the attribute
  column name from "Flag" to "Attribute";
- improve some more doc language;
- add Amir's Reviewed-by tags after the requested changes (thanks again!);
- remove overlayfs bug report from cover letter (*should* be stale now);
- review the xfstests.

v5 changes:
- split the v4 masks patch (3/7) into smaller patches, and separate
  get_only_masks into the overlayfs fix patch;
- move FSX_COMMON / FSX_RDONLY_MASK comments into the rename patch;
- add FSX_EXTSIZE_MASK to the rename patch to avoid having to always OR
  the two extsize macros in the later patches;
- simplify file_attr_to_fileattr() with an early return when !use_masks;
- fix mid-series ntfs regression by guarding the COMPR/ENCRYPT check
  with fa->flags_valid (kept in xflags conversion patch, removed in the
  masks conversion patch);
- move NTFS_{RO,RW}_XFLAGS macros into the xflags conversion patch;
- replace open-coded extsize/projid/cowextsize check with
  fileattr_fsx_ok(), rename fileattr_has_invalid_fsx_masks() to
  fileattr_fsx_masks_ok(), and build it on top of fileattr_fsx_ok() in the
  masks conversion patch;
- docs: merge the two flag tables (ordered BOTH, XFLAGS-only,
  FLAGS-only, drop RESERVED/EOFBLOCKS, add single-fs notes and
  descriptions);
- docs: clarify {flags,fsx}_valid for get vs set;
- docs: document get_only_masks's writable-counterpart requirement;
- docs: add the Filesystem Contract for Masks section;
- add patch comments for 2/12, 8/12, 9/12 and 10/12.

v4 changes:
- add patch 2/7 to shorten internal xflag macro names (FSX_*) and document
  FSX_COMMON / FSX_RDONLY_MASK;
- split ntfs conversion into flags->xflags (5/7) and masks support (6/7);
- add use_masks and get_only_masks selectors to struct file_kattr, and clamp
  FS_IOC_SETFLAGS in fileattr_set_convert() (as discussed in [9]);
- rename fileattr_set_{rmw_to_mask,mask_to_rmw}() to
  fileattr_set_{to,from}_masks();
- reject rw_mask == 0 and clearing value attributes with non-zero values
  with -EINVAL;
- add FSX_FSXATTR_SET_MASK and clamp unmasked new_xflags in
  fileattr_set_from_masks();
- add fileattr_has_invalid_fsx_masks() and use it in ntfs_fileattr_set();
- update docs per v3 review (focus on internals, reference man-pages,
  VER0/VER1 phrasing);
- dropped all Assisted-by tags and add LLM-usage explanation above.

v3 changes:
- refactor the big if/else in vfs_fileattr_set() to a
  fileattr_set_convert() helper and simplify (hopefully?) its code;
- drop fscrypt flags -> xflags patch and just use xflags_to_flags() in
  vfs;
- add FS_XFLAG_COMPR/ENCRYPT in a separate patch instead of in the ntfs
  one ([6]);
- move FILE_ATTR_SIZE_VER* variables from the uapi header to the
  internal header ([7]);
- rename AT_FILE_ATTR_MASKS to AT_FILEATTR_MASKS ([8]);
- change "legacy" references to "rmw" references in both comments and
  helper names ([8]);
- add docs.

v2 changes:
- make fa_xflags_{rw,ro}_mask in struct file_attr __u64;
- add AT_FILE_ATTR_MASKS to opt in to mask semantics instead of needing
  unreliable heuristics on usize and mask values;
- reject intermediate sizes between VER0 and VER1;
- reject non-zero masks on SET without AT_FILE_ATTR_MASKS;
- add patch 2/4 for fscrypt_prepare_setflags;
- add xflags_to_flags() / flags_to_xflags() and
  fileattr_set_{legacy_to_mask,mask_to_legacy}() to translate between
  legacy RMW callers/filesystems and _mask callers/filesystems;
- clamp fa->fsx_xflags to rw_user_mask in file_attr_to_fileattr();
- update fileattr_set_prepare() to validate capabilities and projid
  changes against rw_user_mask / xflags;
- move the rw_mask == 0 early-return no-op from file_setattr() into
  vfs_fileattr_set();
- put FS_XFLAG_COMPR in FS_XFLAG_RDONLY_MASK only (keep FS_XFLAG_ENCRYPT
  in both FS_XFLAG_COMMON and FS_XFLAG_RDONLY_MASK);
- update ntfs_fileattr_set() to apply only bits selected in
  fsx_xflags_rw_mask;

[1]: https://lore.kernel.org/CAOQ4uxg8aVcWyNiFDk8djdn-M3xJcu_7-kRxVq9jjFsbcGp1ew@mail.gmail.com/
[2]: https://lore.kernel.org/CAOQ4uxjVQ9cjV=_jBjQtNg9zCuWUEJT9KNYMKV+1jwBkHen5OA@mail.gmail.com/
[3]: https://github.com/koraynilay/xfstests/tree/patches-in-queue
[4]: https://koraynilay.neocities.org/vfs-masks/fileattr
[5]: https://lore.kernel.org/CAOQ4uxhyGgr_vwT=QaZ7-1r_PLuCQm9538dzO1yHpEoEkz9W_A@mail.gmail.com/
[6]: https://lore.kernel.org/CAOQ4uxgJjy3TaORBkMOdef-JvzX2uA5K2sbMDEcLqmpkedsESw@mail.gmail.com/
[7]: https://lore.kernel.org/CAOQ4uxi6oyFj_A9nPbgGeSufGo11L2N=QxLi2DW=ZKy25YQ5Tw@mail.gmail.com/
[8]: https://lore.kernel.org/CAOQ4uxhA+93bo5WseLxe7cAvJHJ8eQodoQHLwh=iToyEVkeXEA@mail.gmail.com/
[9]: https://lore.kernel.org/DN8RMUP6F5CI.2KSDF5TMCRO1X@gmail.com/
[10]: https://sashiko.dev/#/patchset/20261207235205.2180813-1-koray.fra%40gmail.com

koraynilay (12):
  fs: use goto out on error in vfs_fileattr_set()
  fs: rename FS_XFLAGS_MASK and shorten other internal macro names
  fs: switch fileattr_set_prepare() to xflags and refactor projid check
  fs: factor out fileattr_set_preserve()
  fs: add VFS implementation of xflags masks to fileattr API
  fs: add UAPI implementation of xflags masks to fileattr API
  fs: add missing FS_XFLAG_PROJID xflag
  fs: let filesystems report fileattr masks on get only
  fs: advertise COMPR/ENCRYPT xflags in file_getattr()
  ntfs: switch from flags to xflags in ntfs_fileattr_get/set()
  ntfs: support the fileattr API masks in ntfs_fileattr_get/set()
  docs: add fileattr API documentation

 Documentation/filesystems/fileattr.rst | 474 +++++++++++++++++++++++++
 Documentation/filesystems/index.rst    |   1 +
 Documentation/filesystems/vfs.rst      |  20 +-
 fs/ecryptfs/inode.c                    |  13 +-
 fs/file_attr.c                         | 392 +++++++++++++++++---
 fs/ntfs/file.c                         |  98 ++---
 fs/overlayfs/copy_up.c                 |   2 +-
 fs/overlayfs/inode.c                   |   7 +-
 fs/smb/client/cifsfs.c                 |   4 +-
 include/linux/fileattr.h               | 136 ++++++-
 include/uapi/linux/fcntl.h             |   6 +
 include/uapi/linux/fs.h                |  38 +-
 12 files changed, 1068 insertions(+), 123 deletions(-)
 create mode 100644 Documentation/filesystems/fileattr.rst


base-commit: d8d9179592a52044a52591b31b914cfc0edbf36d
-- 
2.56.1.dirty

