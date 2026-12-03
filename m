Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796321417;
	b=x8Kj1vSx7sV81KxIgtmyEo+YVBB4T4Wck0zAnwdxO2AmGOZKGQzsp2x1kdqZi/FcdHuF
	 pjgZs6UnsX+A/VcX2BU7SjyGCCJ+6YWAi0DZWiRSeCNVIa2Ciq/kujJMpcPkwOtJk7WWX
	 kMV5XekLJj1TqzhDW0tjDqyMpgm3jzz24x8n/Yd4oSAs6Gn3WbPJ3rhX+9Mb76w4px50a
	 wEBp0JAsZ0mX1ElzJNZvoiVAhhW+P1aV+O6bfVCB87aBV6JfcFUydN346T67kIIYnKb+3
	 I6UJZte6Ie7Ysj/ItJBLsxlAz34u/hN9RLQZXEEZPVHa+j0l+IeDFkg1W6flCZLIGuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/GYYucpcKWxflbyGceRTufP2GOxw/cVoDUtUZDJbASU=;
	b=yLoHO6CpSfnv2CsUcayF5yNl+FtjTKggskfXqPC3aH3Sgz6PYtTntuk9ZiE1oxFaCvSx
	 0KAhELn02eCX4zBuLO2Z2n6sZDylRhTShNBf7z15UdZxXFWz/toJi3HIfpSftH53Uw9ci
	 R1VJcR/Z9E1DxJJQS+pPDVpenXcFm37Q/+YjLXFAKmCux+EC1VHrbqG/5Unahem1FruG5
	 5ulD/pHlZcmhAC+qo0QpL70PNdA0ZjquvHf2RZB2LSLwP3qcVwq/hKFC10iOJONA6hAge
	 Xhz13cW7ejop521+vuYpFkjLAwQ905gI3WD7WOQyxzlTh42634P+r9hW/Qn5HO/yJAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vOCpkKQk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C50C7606A32F
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 18:10:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C50C7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vOCpkKQk
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso51006a12.3
        for <linux-nfs@vger.kernel.org>; Thu, 03 Dec 2026 10:10:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796321415; cv=none;
        d=google.com; s=arc-20260327;
        b=SzKt2eRbdH4E6XtSb/IdI0icbOIjRl0RQy3ddCb0LrTZWTPArO0zTqpTZN1AHLObgU
         x13TFkqKRd5ktzKL4A2MOLOCwsmEMCO4E2Wu+7E62xEB0sYMklWek/p0uTQVt///OGSZ
         1T8tvemT1qu+vN2OVNBFx+FW6jNpP2TkaHYwb0OJX11tMV2CzWs0bnal1ZE6AW+Rux+I
         GIRLs2b0LZu1E9gXDtf4Fq2AwJ7McsItZXaXeB1sy+L40cn1N91oViHymBzLGXTDQ2Nd
         xC2k9njZ0AkzMcBWGLrotdsKBZfIBVArJ5EbKJUOcH0dKV4i8tlUDZZnMSkkoNCrBIF9
         XsnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/GYYucpcKWxflbyGceRTufP2GOxw/cVoDUtUZDJbASU=;
        fh=hfjfexe9J+YzBMG5wxaOK5qUjG0dkLG7cdT8/8B9XRE=;
        b=oRzAZ4SEoJpQ4VPjCyigcxawUL2/YzLkMsGnz2mxMs3JrdC3guGIuADJuQh/K4Jogz
         Z/XV86ejJJlC1Yzy2lXYfncJB/FsNrapfxeYqFuZekTBqyRdpHYbAVuHqEck5wWcUgDA
         oDzelDNzTM4mBPM61g6nnk7qHTQeI5lKqCE/aBAWbuwB5ZL6/gSqExIPfpYf0CWvhtS1
         ca2mPuOMENofLIEHCWELDzpXLq24+pbpqJKJkftKCj9gjcVl/xVP7LZxYJU3T19m+jcm
         5DmWNkCvC+Prmi13Ja2VT55K5xFjmx8FnUlOdYx6RzHUsAgt0FY5VJRx08hCVoLiH0GW
         fHIw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796321415; x=1796926215; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/GYYucpcKWxflbyGceRTufP2GOxw/cVoDUtUZDJbASU=;
        b=vOCpkKQkj2e9H65CMmN5shnG6hX9vXLXnkjIZGIK08wtcg64PQVYQJuoTO207tcyu5
         SmMo+F7IC1wWSqqo3UeIqJnelvPFGz/WI3Mex/YQt15THMgvvW+2lUkfKVPfyfWWqEEa
         rL4gKGoYyEdJqtlzSuj3mShPwy0HR8GL7zaW//31Gbrwkg3/ebN0jqFEpUXs0bSr1NTF
         27VAPBXDH/tdu8rxXvowqnx4eIqySUiAT+M1NVP6exIMFkn3NxsryPeyV9TVeC+VRPy6
         l6tkVe7xvdg2rQEmfum6QhdSyt7KNYW7B9nOw1GxxR2b5aWq/9QSmblkZWHe8QfA+fCG
         Fv+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796321415; x=1796926215;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/GYYucpcKWxflbyGceRTufP2GOxw/cVoDUtUZDJbASU=;
        b=RKEBDbxcUTOG8Qt8bvJfQ+VECKcDBj+K1eIMt6EG7WbPFD26s8E6geG5SeIHuXHrTu
         IBnBPkfJIIRGNY8J7cOlaFpzotQ8lJ1qKB2oNdg0o1vEJoo+m5zOlueNuS2sETACt9Bk
         lWHHlVqrssYXu9wKLRLnroVb+qOifZS+jxfzQASptQ29pewSxGLW1MtzK3csolnPK0Zg
         A834EKFLMzx4igV7NuNLX8GrVIW8lBDkOL+ZSZjFjDWh7I4pZhqjRPERdrQQe4AA/b+B
         6EXfcvGZt35yVRV39bcWTXne/9GfQgKHw1cNdUIkQdXbczPsM51Vg76EhEOZKUxhrNZa
         PcFw==
X-Forwarded-Encrypted: i=1; AL+hErEiAHts4vtRRgo7JvqANk5jF1XHXJ1i3JCDYCtyExJxmnAZpo954a7O0ROZeVFYYQco048naNUbzyo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/EX06Af5/NltFShqLOI76zM78m/tdRxPGebmecxK6WFkusUPit
	fcy7QKhHPLOQWuUCaq42w4/+B0tivPuY9j1VwyKYQowJTAev3tuvOqH1knp5+UOKmePNOyMJqfX
	xs7XWF74eo+10CLnr8dHUiTasGylpYMc=
X-Gm-Gg: AZFdTZf8dMMQqfBBoFNAyil0q2KTtcqvcoEBuMVgnKvbAJfSxN9Dw5Krpz29myRRcLk
	tDDusRowazqmw6ut35HEIJ8Vc99GnyXgFjI3okswYKRcOD578zEbvQZNzBFVpnLJa7Iqol4IsHI
	zEM1RmPcws07OXh12JyrHVBZAFR+KCPNSfwEY7C/RukxiSlo38bkaouiS0lmVNWvS97ywy8IDkV
	409JVuuVNBDMHdMOg72HhXnUFJmhK3gUOof9Y+Laqy1KNLAIU1/F4+F1zb08+s39MWOdJ9x9V4z
	HUOKvwYoRHfLJCFU8SWTH8rzhEAbYV2YxOx9xrjP7yfuYeFgEm29RL1DVydUyZwVDxpGvYzaJsV
	7LzJpRr2feBTa/Jo82LAi2PxMdD4Sb6mka7OQ5LnIRKtaQCf+d+zK4q0XcQYooAqLIj+b2A==
X-Received: by 2002:a05:6402:4028:b0:6bb:791:ff67 with SMTP id
 4fb4d7f45d1cf-6bb079203damr23500040a12.5.1796321415012; Thu, 03 Dec 2026
 10:10:15 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com>
In-Reply-To: <20261202215427.798262-1-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 19:10:03 +0100
X-Gm-Features: Aa3M54ozDn8vu2sXnJS7W6n20Qa7H0eQO_K_34X8igxOncSWvpJqSEHvkF-YoRM
Message-ID: <CAOQ4uxgdMOCuFKBjGv0_6CKwgjTmPpcrhTwBo0=OBMPVA6Gzmg@mail.gmail.com>
Subject: Re: [PATCH v4 0/7] Add f*_xflags_{rw,ro}_mask flags to the fileattr API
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

On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> This is a follow up patch series stemmed from [1] and [2], splitting the
> _mask change for the fileattr API into its own separate patch series.
>
> The series extends the fileattr API with xflags masks by introducing:
> - fa_xflags_{rw,ro}_mask fields to struct file_attr
> - fsx_xflags_{rw,ro}_mask fields and has_masks / use_masks / get_only_mas=
ks
>   selectors to struct file_kattr
> - AT_FILEATTR_MASKS at_flag for file_[gs]etattr()
>
> These masks have the following semantics:
> - rw_mask:
>   * for filesystems: advertise which xflags they support changing
>   * for userspace: specify which xflags it wants to modify
> - ro_mask:
>   * for filesystems: advertise which xflags they support only reading
>   * for userspace: ignored
>
> This allows userspace to not have to do a RMW cycle when using the
> file_[gs]etattr() syscalls, avoiding possible race conditions and
> simplifying their usage.
>
> The series also introduces the missing FS_XFLAG_PROJID flag so that
> programs like chattr can leverage the new mask API. FS_XFLAG_PROJID is
> kept out of the legacy FSX_FSXATTR_MASK and defined as part of the new
> FSX_FILEATTR_MASK group of xflags that will be used moving forward for
> any new xflag (like the one proposed in [2]).
>
> In addition, FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT are added (as
> FS_COMPR_FL and FS_ENCRYPT_FL counterparts) for fs/ntfs, which is
> converted to the new mask API as an example. Old programs will also get
> these new flags, which should be fine since xflags were made to be
> expandable.
>
> Documentation/filesystems/fileattr.rst explains how this API can be used
> by both userspace and filesystems along with the various semantics (it
> doesn't go into *too much* detail though, since that would mean writing
> the code itself). The rendered page can be found at [4].
>
> The series has been tested with custom xfstests [3] (generic/816-835,
> xfs/611, xfs/673) across NTFS, ext4 (project quotas), XFS (project
> quotas and extent size hints), Btrfs, and F2FS.
> Note: these tests were written by gemini and not manually checked,
> before sending them upstream (if needed) I'll have to review/rewrite
> them manually.
>
> IMPORTANT NOTE: there are quite a few bugs with overlayfs
> (generic/832-835 above) when using a masks filesystem, I haven't
> investigated them deeply yet since I would first need to understand a
> lot more how overlayfs works, but the robot's report is in [5].
> A few of them can be fixed with the robot-proposed simple diff at [10],
> but I haven't investigated much why it works (as I also don't really
> understand well how overlayfs works yet).

You can ask me ;)

These bugs are real. ovl_fileattr_get() reports the real layer's masks
as its own, so overlayfs gets masked set requests, but ovl_set_protattr()
treats fa->flags as the full set of flags. For example, chattr +d on an
append-only file would clear the append-only flag.

This robot fix [10] is correct: overlayfs does not support masks on set.
Please post it as an overlayfs patch in this series, before converting
ntfs of course.

Thanks,
Amir.
