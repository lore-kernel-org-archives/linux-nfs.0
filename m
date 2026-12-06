Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796565708;
	b=LR+67FCWzevyx/CyFOmc4c3VBAuESk4PKY2QY6m5r6Hm+wh8kVjJgZLn3wGAByQJS32n
	 Q7rdNIvHutHk/efUwQta7K9d1MvL2SCaIaghi8CmY71Y7KwosRb40Rjbj2f7BD4L9dwGk
	 do4zJw8gUUwg75sxqyd89HbuwIZe/9MSirqgSs1qQ8c2Zyq5vC26WEGd94hhsdNj5RovS
	 Duy2jore8T/On/NsmBDy4h/Q1S7g81q+eWqBFPSGOv+jze9CSGPjD+LbfkMWk+RJzFCav
	 MLgpdw6YU0nYBR7c59W00n0eyDa5aURHHIaLc5VTUJWjhJkMPg24l6b7kP9z6XuTuVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wte0mkcuBH02bIFbZZTQX3ZWB6VW7tw/1FJQLJzn3ig=;
	b=cBGdn5sL2LAesMxPwx/CewDD2ZvcDj+IU/F1NyziF7br4Loj+5KyBJBl5BuJ2ayLu/+7
	 pjNoK3JCgYobxzoq1owMpzI8mv9Ew/DpQ9mmTtzZl/Lp1SQNuy5K/uXRNGElpiJW1WP0D
	 veDVBQSVFnHTwCgmldMRHtUBJwz22HixaJefC4VyP9GAMBZAKG5gZxEVIJL7Zh5+VHCKt
	 uHnImcrHc776BqUVgMpOOfvBkku7XGcuU01fEugesRZpHGrY2VIBAoF0sBjBshofGOflj
	 tmvQ7xkVDvMy3zczlytrwcJ2lzwgEjAbbl9bud3tpfWGE9+kxQ8468PgSINDYWsB5/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=roVMesne;
	arc=fail smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84B82606A324
	for <linux-nfs@vger.kernel.org>; Sun,  6 Dec 2026 14:01:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84B82606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=roVMesne
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so3462882a12.1
        for <linux-nfs@vger.kernel.org>; Sun, 06 Dec 2026 06:01:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796565707; cv=none;
        d=google.com; s=arc-20260327;
        b=Pz1gtcBfykxOsUhVpqhPltkmclaXIbDDmLngj/HyaBxN/N3LngSD/OoaPqgSGFLcPW
         eEO+eyvV0mYjgRuVeXLaRaclNr8Sq1QsnznuyQ1b9cbdwvNe1NEGbOYkTTZ6vEB8TK1N
         7pekuDdl+TQXC13+05dvtKwz9S3Vm03Mo+Y0p1PHoPQLYDSmYHnRt/cy65wxjS5fkiq4
         gIg2y3S3whIaW+cS9FJaOHHc/8mrIGYXpUTgMZl2cGhOoP6l4dWemEabfQ7PIuG2xg9E
         VePnWuBdtysy1e4InZOw7p4VrgURNusQISygtPXPVGKLLfcDuHitQHSjgEVsp69rfFMN
         UDBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wte0mkcuBH02bIFbZZTQX3ZWB6VW7tw/1FJQLJzn3ig=;
        fh=LC4WHv/5QQH+hnuWIgMKZHSkzonBaKlNT7Y2o4w+rwM=;
        b=BbZNUUjzM9oDaIpzVX1KHGkWtDj2hEEpwI9aIN+BHoEPOqR4I/ib7YfNYw6CFPyUWs
         EZITDKjLVU3FSxORNYO1il9bHSssNRsLghbWlt1j4m4SVqdrevctH+aD/DLT7w9uvujy
         1XGha+ln+NpyurVsS3DA1jmWWUEjnkdg+PPeuEFJFqZF70van3ylZmG2HtUX0GDC3JCN
         Yea6BGh1fPSDnJKa+DCPMiQEdNnFRYftvc7ZyEcnvYVL0VNfLT7R+gbleQdVDjbhjGal
         YwTdp/yM4qhGZV2zG4kKiwyqYSnqycei8V0w3l05QgKvHhrpyROxgCFI6Ggf1m+ABykz
         zjtw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796565707; x=1797170507; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wte0mkcuBH02bIFbZZTQX3ZWB6VW7tw/1FJQLJzn3ig=;
        b=roVMesneyWVyYn5RFnf8dJ1jjqwbzM64eJjwHAxbgiFvzWA/DN7/OFA2IjusGqYZNX
         lmSWuuriFo0nt5B5YjN437uVIRpKKzYp+kOolONJAc7lortaikPCo9Aea21IB1YUMNmi
         x/BR5nns6K80KYSNEsz6kSpshRhRu2QCJf1xoqVVyk0prfD38Sm3dbHf3HY/u8Ge5BCs
         nnDVL08YlXRIMUvkaO42pGVaFYt3VFOvyzcBIJvnlHfZ1kxmh+0k5y55Gw7R63GnIQ+J
         Jaz84J/sb/KFgTJ7G+RSL2W0KZLRRRpJygRrjfpkGWYz9FB63PRPzKpE/NB1JXsAjlHr
         7zpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565707; x=1797170507;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wte0mkcuBH02bIFbZZTQX3ZWB6VW7tw/1FJQLJzn3ig=;
        b=wlMUv/K5ndaQlL/uSLorYsZLjiGgM0NODsFlelzHJoJlboaTASH885puKB8JaQJDMX
         APp5tjPvcu29+2Jh/jYvMpM5RLaU8N8P6RnmAmJ9hVt7Env2ON6FhHk7HCn/I5MThr7d
         CNC+F9LiKJg5/iR3fJgjfYzohB0GWX6laKiF6wuTro0IIC59ad/4OHJa9ugaMoqR/JPA
         +tn09vfmgH67yWDz67ljuCt0zwogorS+NfmFnRoV67XUs5IamphWAA4TipP76djFmYj2
         7lcmZ/HV2Tf6g8T29YlIOwi767AmwvQAWaZaxLqckdL9iGZP3P+5beVLRxE5fqHWXUCm
         YOgQ==
X-Forwarded-Encrypted: i=1; AL+hErHxl4a7w4klhfkSGx8iePp6uVym57wc6NepvpdOzUu2KNlWVxmyNsBEniGM4NQTv6qu0S86ReoQVA4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwf3/FbHXZCUDGB0Vl5ItxuSWOJPWs6sykw753KKvcwkl3OJe1
	tGu/Rnu901kJOFHKW/WxMG6sZqbMaq1gHUxaj2QSB4IW848SFS7whLvhtsJAcvd7IbBlVKe1awN
	l14TRkGgcmy5lvkXgnq2yXjM3jB5lico=
X-Gm-Gg: AZFdTZeSo0rq7JNBXAmKvAQnlboV6NjO33+rHbI05HBiZiy+ycBv/EL/K5zylWeEnE3
	R21gxE9rd95T50ReHvxmg+SAe8EUtKaCzsCgf+ImsEI/IciQz8/GBsNSBDlV4rnlRJvuoOcMa0Q
	nBdeG8E1UqfragLCO8FPPxNms2eLKwZ/VG+ZCh3IlCnsLVlueDjQDvmdEIy63ocHVvscdNhxT0m
	Q86dqpULkyIZ9OTkn1ZhgVs+7gfnB1X76Isj5Q3N+ZHIZ4U8awY/ebZy5j1pg9ZCnhzgak35Hv+
	b7mJVq2CzHTIoGM/+gRWNp3TPrPJ2OY4HDXPorSUa3xkXMaV4H7Ey8hPXkuEyH8IQrQK6Eh6bPl
	kKLgCL+QJ+/gMAvevmMwIbq1YlOOyV3timu7HzpS8Y2pe2XM3YXk6jC+uFaSuBYqheVYmFQ==
X-Received: by 2002:a05:6402:c9e3:b0:6ba:1347:5cf with SMTP id
 4fb4d7f45d1cf-6bcc04e40d0mr4036749a12.2.1796565706404; Sun, 06 Dec 2026
 06:01:46 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-1-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 15:01:34 +0100
X-Gm-Features: Aa3M54pdln4fXHGCNuYtIh-TI7H5K5JZKuVaPaiH-cWsxxLycjNIL0G3OkftpwQ
Message-ID: <CAOQ4uxjZwCwy+01wVG6M_zStJdqva1NXkePMVkknzzN8h4tWxA@mail.gmail.com>
Subject: Re: [PATCH v5 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API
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

On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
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
> Please also check the specific patch comments.
>
> The series has been tested with custom xfstests [3] (generic/816-835,
> xfs/611, xfs/673) across NTFS, ext4 (project quotas), XFS (project
> quotas and extent size hints), Btrfs, and F2FS.
> Note: these tests were written by gemini and not manually checked,
> before sending them upstream (if needed) I'll have to review/rewrite
> them manually.

v5 has "conditional RVB" from me on all the patches.

Good job!

I think that for v6 it would be good to upgrade this statement and take
responsibility for the correctness of the test coverage.

Fully reviewed, fully tested series is a good candidate for merging.

But also an invitation for more reviewers that arrive late to the party ;)

>
> IMPORTANT NOTE: there are quite a few bugs with overlayfs
> (generic/832-835 above) when using a masks filesystem, I haven't
> investigated them deeply yet since I would first need to understand a
> lot more how overlayfs works, but the robot's report is in [5].
>

This comment is (hopefully) stale?

Thanks,
Amir.

> To help me develop this patch series I used Gemini 4 Hydrogen/Neon in
> antigravity-cli to audit the code, find edge-cases, propose possible
> fixes, develop and run the tests above and help with
> comments/language/style.

Thank you for disclosing that.

On a personal note, since it's hard for people reading that to know,
I would like to say that your work on this series has been an example
of good use of AI tools, with plenty of supervision and personal judgement.

For fairness, in my review of this series I used AI tools to help me find b=
ugs,
check bistability and suggest code and wording for some of my comments.

Thanks,
Amir.
