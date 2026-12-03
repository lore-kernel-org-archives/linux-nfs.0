Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796336996;
	b=07t30elzPJPQv+SQzu8hcpwATblDrETPWCEYMrIBwYBjBo0f6vMntgBKTQgYc4QLIe8+
	 TCc0nyWAySA89wNirAI1f0FiJhHDIZkSSsN6AYS3e7Ot+lM87+lVb7+1ke+qBBMa/Exvn
	 QUXWk4d6GvOlUc0elhfKw49kSmFezcnzMhLMk4EyGbphn5kqlH5TUPuCDkKTlcLpg1UBq
	 EZaXiq0p+BckPetaRSIn3hH9zDc+fw0HdqOg0QLouZFr1KhdxcgxoQqCIu/TcJELQc9S/
	 wZsy3Qn0EZz7s55wqsTt2CFumSmLEKfL7rX3K/z7UNXTEztKcfokHfnOXaRrDwIY0BA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796336996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SBSJAUI1e/4yqLAr7BKO87IybMSIAutkjMsHcAt3Dic=;
	b=x6tx9WDZ18jmNDNiOdYMW7t8iQqOxLx2BLlaD/zBdsI8QISLI9o4E0ECodVRsf5DtvEO
	 dPyG6QFd8oskYfVgOGjrAvlXYfsUhuESmQaNsDm0Uzs2EajCl6rFnCULvadB8X2vsuVTj
	 8A9hiyVo79qqVWmQxKVfUJ2QAnBKI3wSXqC9oS2qcT5MmFYjMiLZTRKwb7k4JlZ+vYadZ
	 /UDhSHPZq1a+TEK9C9ZY3erzh66R9SDKhT+PKUNkrQHNYfYJ9IZkQ9lwLTEMcGhNbk3s1
	 hbCU1E9DzZyQ/nJ+BmIjN9ucJijk7wrjwApyCrSh+jCTfy6kF90thKSfQ4v4+7jfzOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uuqW24Vq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC7FC606A333
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 22:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC7FC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uuqW24Vq
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so382077a12.0
        for <linux-nfs@vger.kernel.org>; Thu, 03 Dec 2026 14:29:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796336994; cv=none;
        d=google.com; s=arc-20260327;
        b=qXN2DuqlkUgmxXVuDjaln53d9eqZEoMlz329hecfM2zVHBDlyKO/Kuq81Ab2/OK8sv
         aQfcJZVfXpkl6bLulTvwmz+c/PrAaShtzoxJqpy7ZEpvdH+T2rCPqR4VhytNfzS6i/qP
         AdTibZ48pILdjRcZSNYwpExTSskqZn3cA2utg9inWJqMAWmEqmlQJjP/KywNwVpxHzYx
         807INm1NuQK/0XgQozjeyZkW5bVinxSKUEj6Rn1WmEK7rpnoS2aHfiUXzWIZgYq9H/M+
         sXWI2LOuQbsX0odvogWrHL03r4tc+SjaP44Xp513CipnHJg3wikNPsBkRw0ho/VqlLR6
         x07Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SBSJAUI1e/4yqLAr7BKO87IybMSIAutkjMsHcAt3Dic=;
        fh=kosFeeDnrCdo7sxlw/er6jI9q6WjVdI257hFsMP3WD0=;
        b=lDCCBP+P/4I96si29x78e9rwX9dYRwmcnQHQRbO0aLLiEYkxSKzQmkKDicEv2d0/kz
         RfkFFJkyN93gOjmlbCLrwrS5kzL7I0qsUKD/FxmwPpgz0DZ1gPO5eB7Zg7WPcXb4P19F
         o6Bk8mt+nKz7sWN7lymZ/iM9K9WX6uJ2a2Zv480fId7Qlp291P53vqjwjRABFufAeADr
         zKQhxmfzEHM7UEIl3bBiKSxXT/yhXmDZ6/4uHiUecvvwcI/xGVJmmHKaGxkpN0weny4D
         pz6j/XGZXFFw+Li3S/sl9toCGx/fWsE1p3kwukiNtjoqVSIuaZwoYq89/QdGiSiCr0jZ
         RwJw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796336994; x=1796941794; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SBSJAUI1e/4yqLAr7BKO87IybMSIAutkjMsHcAt3Dic=;
        b=uuqW24Vq7Q/oJM3HAPuyMiSbyKmXaaM0VkIC5nOI/6khjXbMxxUOrgKdx3MAKgcLrU
         wOlREhi7CIOeecoXDuDZ98DGnf7Gpq7rfX3v6dUWXFj9lOL9a1NONWCEO6Ca2V9BUA+h
         r0NREZ4tOHRXuui0EjzushpfZROnedOBIBaIDXp89Pi1rDynSZNyMw0iJiuGAYz40sH0
         VEDrrIjtRNiznSMmCBjDk02RD2vWSqk/TRrtFdx1nwV6e2UTsgvUf7mECatwSHq2kMay
         VZEKhLzgYnX4aOmSm0ocWjW0fYOXO4chtOSGj493CqiY1cwyZgrgpFqYg3pevS0g558Z
         PR7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796336994; x=1796941794;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SBSJAUI1e/4yqLAr7BKO87IybMSIAutkjMsHcAt3Dic=;
        b=CIcCjn+4BIkhNoOqYuujn+D9cagNgIOXp81ctrcMhFmefqWE0r7kG44wAVWmF9ES3z
         EnfvJDT0vR9vMdRy7k5TzL77U1hl2YS79HUKEu6V7S7Jjf/w3Q2xiNHOlWuw/uwYzxQZ
         u3qe7U1981QduvnEIpBrt1XNpMkC2K/U2WbiT6U9OkIVE7U6UULeFZFyqIpAf9T26xMQ
         yk1/525bHL6PX9r9WCewKaHrXAIqUT7FyauAwMdAmSSJOj9QIdUJ3daHFDdXKX1ZfBIQ
         w0schlcLmxDBcn0tOBVQDCee3+1RrVUxeTz8eOytQysAYB84tF9EEyn5WYH3mGjmn9UC
         Gz5A==
X-Forwarded-Encrypted: i=1; AL+hErFCVPSecQ5wf3Zx/rOT1b+56dEDc1JpaXPA1p3BJbhYUgualOgm8eT1WeWkl8HupIQpUXJJafcF2Mg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8z9GJyZ8d0brJfGurDg6COU4qMeBz9nyg0LNSe99WCYk5psjUr
	yxuUK2GE1mD8LEDsk2LpgCJqL9JFPST2BBQ6je+mtTeUm2NVDTS4Awj7ow9En3rn8YhrQIV1cVf
	4AEnAE2Lgg225Az+g1NnekOu/EODJMYM=
X-Gm-Gg: AZFdTZd13kgfusRKAVeUqlq1o/c4EoX990nyMCZC//2SEqftz2JKXC/TzR0iTGVyoXb
	lblT9KIbaKonH+do4dRb8wdFap/ZHdocKd0wKxQ5IiTpfDu1U3I18LQ5/qlhHby3jPCXZZOUgla
	LIov2i5xd0czuNMkY8KFWbQ8CBHgBBcyTQX0XXYdKWqSlCw0kBe6G9yLAMPflGtmHsQmEMuHLP7
	lwp91568+MMqeMEA0nQ936YV3U350uTCLrFz4aL3s4utdxDbmWOLwx7NrG9KiPbSdct52S8EUwv
	SSQdUOF4fQSkt8yz1yB6SFOdEr1k+3fAuq2ni74e+hgo92f61MTQWselsmWKREgUkL9NBKW29Kz
	IllO73gRet6w5tqd3ARGXVBCjI8UOeqFsSe2MTsAuDdjKCULE/hNJlf5IvqLC3D8rdwJzdR+nML
	xWd1fUwCSddF2QxEc=
X-Received: by 2002:a05:6402:1941:b0:6bc:6bba:1e5b with SMTP id
 4fb4d7f45d1cf-6bcc0d6badfmr142019a12.17.1796336994124; Thu, 03 Dec 2026
 14:29:54 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com> <20261202215427.798262-7-koray.fra@gmail.com>
 <CAOQ4uxj-fy+Js_03YGQdpgb=nje6K583wZC_wRgrEbwShPqEAA@mail.gmail.com> <DNBFX0TWI3EJ.11K0JQ9YMMN1T@gmail.com>
In-Reply-To: <DNBFX0TWI3EJ.11K0JQ9YMMN1T@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 23:29:43 +0100
X-Gm-Features: Aa3M54pbxisTPwmpy2035Buz2I7JAmJXU132WkIiYWZ2ql5VAedUmq8KzvgdZfs
Message-ID: <CAOQ4uxgRSEoRD97_KY2X0aoYRwnzE9r7xbr4b7TaodAnEQVbsQ@mail.gmail.com>
Subject: Re: [PATCH v4 6/7] ntfs: support the fileattr API masks in ntfs_fileattr_get/set()
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 11:11=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Thu Dec 3, 2026 at 5:55 PM CET, Amir Goldstein wrote:
> > On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com=
> wrote:
> >>
> >> Add support for the new fileattr API with masks in ntfs_fileattr_get()
> >> and ntfs_fileattr_set().
> >>
> >> To check for unsupported xflags, add fileattr_has_invalid_fsx_masks()
> >> helper and use it in place of the previous checks in ntfs_fileattr_set=
().
> >>
> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  fs/ntfs/file.c           | 72 +++++++++++++++++++++++----------------=
-
> >>  include/linux/fileattr.h | 31 +++++++++++++++++
> >>  2 files changed, 72 insertions(+), 31 deletions(-)
> >>
> >> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> >> index ca088e7d636b..44c025c7280a 100644
> >> --- a/fs/ntfs/file.c
> >> +++ b/fs/ntfs/file.c
> >> @@ -150,6 +150,11 @@ int ntfs_file_release(struct inode *vi, struct fi=
le *filp)
> >>         return 0;
> >>  }
> >>
> >> +#define NTFS_RO_XFLAGS (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT | \
> >> +                       FS_XFLAG_CASEFOLD)
> >> +#define NTFS_RW_XFLAGS (FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
> >> +                       FS_XFLAG_NOATIME | FS_XFLAG_NODUMP)
> >
> > I think you may have misunderstood or missed my comments about introduc=
ing those
> > in the prep patch, or maybe I missed your answer, so I will repeat it h=
ere.
> > Include the above and below in the prep patch...
>
> Ah, yeah, completely forgot about that.
>
> > #define NTFS_XFLAGS (NTFS_RO_XFLAGS | NTFS_RW_XFLAGS)
> >
> >> +
> >>  /*
> >>   * ntfs_fileattr_get - inode_operations::fileattr_get
> >>   * @dentry: dentry to report the flags of
> >> @@ -180,6 +185,9 @@ int ntfs_fileattr_get(struct dentry *dentry, struc=
t file_kattr *fa)
> >>                 xflags |=3D FS_XFLAG_CASEFOLD;
> >>
> >>         fileattr_fill_xflags(fa, xflags);
> >> +       fa->fsx_xflags_ro_mask =3D NTFS_RO_XFLAGS;
> >> +       fa->fsx_xflags_rw_mask =3D NTFS_RW_XFLAGS;
> >> +       fa->has_masks =3D true;
> >>         return 0;
> >>  }
> >>
> >> @@ -207,65 +215,67 @@ int ntfs_fileattr_set(const struct mnt_idmap *id=
map, struct dentry *dentry,
> >>  {
> >>         struct inode *vi =3D d_inode(dentry);
> >>         struct ntfs_inode *ni =3D NTFS_I(vi);
> >> -       u32 allowed =3D FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | FS_XFLA=
G_NODUMP |
> >> -                     FS_XFLAG_NOATIME;
> >> -       u32 readonly =3D 0;
> >> -       u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
> >> -       unsigned int new_fl =3D 0;
> >> -       bool forced_immutable;
> >> +       u32 linuxflags =3D ni->linuxflags;
> >> +       u32 rw_user_mask =3D fa->fsx_xflags_rw_mask;
> >> +       unsigned int new_fl =3D 0, mask_fl =3D 0;
> >> +       unsigned int new_linuxflags =3D 0, mask_linuxflags =3D 0;
> >> +       bool forced_immutable =3D false;
> >>         int err;
> >>
> >>         err =3D ntfs_emergency_state(ni->vol);
> >>         if (err)
> >>                 return err;
> >>
> >> -       if (fa->fsx_extsize || fa->fsx_cowextsize || fa->fsx_projid)
> >> -               return -EOPNOTSUPP;
> >> -
> >> -       /* chattr passes the unchanged read-only flags back to us too.=
 */
> >> -       if (NInoCompressed(ni) || NInoWofCompressed(ni))
> >> -               readonly |=3D FS_XFLAG_COMPR;
> >> -       if (NInoEncrypted(ni))
> >> -               readonly |=3D FS_XFLAG_ENCRYPT;
> >> -       if ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_E=
NCRYPT))
> >> +       if (fileattr_has_invalid_fsx_masks(fa, NTFS_RW_XFLAGS, NTFS_RO=
_XFLAGS))
> >
> > If has INVAL flag return EOPNOPSUPP? do you read how weird that sounds?
>
> Personally I find it fine lmao, but I can see what you mean.
>
> > Why not has_unsupported_?
>
> I did it with has_unsupported_ originally, but
> fileattr_has_unsupported_fsx_masks() is a bit too long and I'd have had

Yes it's a mouthful. If you prefer shorter something like:

  if (!fileattr_check_fsx_{flags,masks}

Is also fine IMO.

Thanks,
Amir.
