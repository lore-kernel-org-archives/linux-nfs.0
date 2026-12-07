Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687543;
	b=QIo+rrTZ9l51Mdb+mpUmC7MtSaKTF/US4DE2EiACqBDOdP9YHcevJjwPUT/EkpntfHM7
	 oFGsvb33WatXh9bnPyCFG/nTKqj3kxtFvggtz7ljXm4/8go3OaYfTk1l/vOJM6Om/8foR
	 pwEO/aDaQpJcdOyT/9uPMY9A+9t0pYN0JaCN6ahj7dfoNw4d6FuapubefrJIDuQ1kNjxI
	 A+uHyfkKf2OvlMFAuLZaL9r/R2vA+QFkgSywRIIOm+z3Bde9t1slvFcAM62/k3ByrhUmG
	 2Xu7NsaptEEN+UJZej5XL9qZyOpxpJyp64lu1J77iQSV18renFXRPd3qn9tXwmfFtdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=P5FUtT/eegzQMlrlCzUZAIVfU5+F2Ml9SHo/yQIHmkI=;
	b=a/Atg5tp62AVBtdR0FFyaCrsc5Fnmrxi2S3mmivKyb/GL4QozECBBmECKFmh3c4YfHHS
	 GaWmyDyI7Qalm0WORqO5+f21hLu3gMXwWYoW8JQt9YB0CbwB9pxAXMmg5huQPQFNt04RY
	 0AJiVnIsNizjLQwKqKFzKeYoiSKpgQHUy6/wyGek6JUsJQWiIwASJrZrQZYlTnoaWyfbU
	 d7UQ18zsCwQH0ikuuyg1nTDZxwIdPC71JVsJOLVmnI4X0MroZSXvIaGwGsz4uhqlrBO/5
	 Y0Sf2ek1tJnKcok06kHDfKPAMxKq4yvneraRqfL8ZkGnDCs01+EbXyrNUP3zJ9BwXGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eyuEAnYp;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD026606A330
	for <linux-nfs@vger.kernel.org>; Mon,  7 Dec 2026 23:52:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD026606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eyuEAnYp
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso4012843f8f.0
        for <linux-nfs@vger.kernel.org>; Mon, 07 Dec 2026 15:52:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687541; x=1797292341; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P5FUtT/eegzQMlrlCzUZAIVfU5+F2Ml9SHo/yQIHmkI=;
        b=eyuEAnYpaxYysXT9guRUYBe7Of0J5fxjrXPt0RhUn5m8gIA5bXnZaDqcHYHVRzMfij
         4eoHRw5EWZ4ZskP0I5q1UVjdQsUNUUP7TNQrbt7G2iRaXxn6BVPL96ZzI4ThMPn9j1sC
         iGTPt7oqfH2txNid/u4KYdnm9WckquL8hQfnFTg2/LXKttuELZuEOSmOetou1rYvU8SR
         2GvmSSRrV2uY3VtfpljE5QyLTsFwk0nRtYE6mCm0+inDci+R2PvDE1me0nVb1e3EHebn
         Er1hy3Vx5nmm0bpeNntXlc5cQoQ0bmg0IV7l/lGBnkvDQtbQOcNaioDV6Qkdm5Hb0MX0
         aFZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687541; x=1797292341;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P5FUtT/eegzQMlrlCzUZAIVfU5+F2Ml9SHo/yQIHmkI=;
        b=X3tualZpkuIyUbyG7z2qSRPb5+jSf2BDgeGeppgPVbTh2VpxpaL0/ke2u7thdXjyN4
         R36MsS4JMDbBjN2U0Ok8dJkhET+5aKsPObH6daBeefXNAsmgeBMzWrKWlO5W8zRioLPD
         PF2t8XIIPMiKcaiMJHNI0g2hthHFaikIM9W8/6AL9k8nrXYSSHPulsI8GiwINcuLe7pw
         n7A2Qc0vvNf1umZ3XeLsVca01CCPRzvGWL3Srv64iVOkviFljuE0XO2ZB+HWRRGO3t6P
         JTAfpuh0/v9ePOPQqrnm0cKc52aCnUoi1lVp08l+bZ8wPp62qnQOR9tmZh7YjzG2qaXP
         rE6w==
X-Forwarded-Encrypted: i=1; AL+hErHE832XJ1PrqV0fryyUzaxhbMiRjv7pG6bmUsGllzky+MKaF8HUpfbikpiwQ6fXJxtnpXtdlSYscx0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrRaq28bjHkYfeUDergvnKaX3k1IgFt6U3DtbXkZArwKOM5a1v
	pB9BbLi3ftInnEvwI6PHS7nHVFF1H1mUziPrw0rByBg8YRGKr6mdodmJ
X-Gm-Gg: AZFdTZey+95/+C4UNaETpSYfa6PK2yGWAjWqqJsjEBAZSYnCn+lZcjOeWb4Z3kzSArY
	lfTJ/lnmDoT0ko2RU2Rw+N0AEBZt+7mDSJN+rEayNbSp7+o7+9bbUfVgKzsen3aoAKK9SBE+MUV
	6+jucUvaaVFfuKhzj+dyBXSLr+pKk4vVq2cxDmJID4thIbb8pEge6bGIl1ryKppl75r/vvg6Hqc
	ZynAE2HMf+DsYSTGLucRjCQnaIBqtJgV6TRd4GQ4ZrHx6EVlFf+UbPli7TD2qNVRf2iVTTDsjQu
	DYHUxgKj8lxleRpLT5fjniYBFUWm57Ls1Gjn/+MYmBT7TtVT7H02w6ZDHPng4j11JndV8g84mqh
	WZrXS0dLcvWvmZkGwWdIYy4eKkb0Vp1UbtafPmSYkhHG4NRaUiJHtJF1DsD2VRkIUs+Zn7Dxo17
	zd9vWCNIRLJ+P9qrhZNWrmUsz9tU4c6F26m9rpTgncmSFcqZruYxpWB+pQd8ZyLTFBxAv2eZ7hV
	9EA90Ueez6mqVpbcjPOzJLyDq4lmEr+TcI9y/HEha6jacxead/GsshgqsBxLevY8GPJ/2RF4P+j
	ENw7DFXFE4p8N0Owsk1ex/k1mgcbfyDkYntDJxdueD29Qg==
X-Received: by 2002:a5d:5888:0:b0:48e:60ed:b012 with SMTP id ffacd0b85a97d-4d1ed1b5b03mr23528710f8f.57.1796687540852;
        Mon, 07 Dec 2026 15:52:20 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm34475722f8f.9.2026.12.07.15.52.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:52:20 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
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
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v6 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API
Date: Tue,  8 Dec 2026 00:51:53 +0100
Message-ID: <20261207235205.2180813-1-koray.fra@gmail.com>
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

 Documentation/filesystems/fileattr.rst | 465 +++++++++++++++++++++++++
 Documentation/filesystems/index.rst    |   1 +
 Documentation/filesystems/vfs.rst      |  19 +-
 fs/file_attr.c                         | 396 ++++++++++++++++++---
 fs/ntfs/file.c                         |  98 +++---
 fs/overlayfs/copy_up.c                 |   2 +-
 fs/overlayfs/inode.c                   |   7 +-
 include/linux/fileattr.h               | 136 +++++++-
 include/uapi/linux/fcntl.h             |   6 +
 include/uapi/linux/fs.h                |  38 +-
 10 files changed, 1045 insertions(+), 123 deletions(-)
 create mode 100644 Documentation/filesystems/fileattr.rst


base-commit: d8d9179592a52044a52591b31b914cfc0edbf36d
-- 
2.56.1.dirty

