Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577789;
	b=FQqpvE0rvtEBqCDsoH+ATEHjfz9a+Kfr+TTCNqrm9YGwsmum5jZiz7Kftyqwf+SsoD7C
	 mIow2n57BmtTBTMWdtDcJtPoEAbZMYGWPl/pMIZDA2yVOQRTphlXHA+SZOgog68xBYi3I
	 LRnKit3XgW7ZD2i6F3gviNb9P+MOAUITK1E/kNo57uK/xwfQhlAaAXvpzEylMMsRoOiQ0
	 PIMpuVPTvl1isC4CQJNbW41QqDOOO/IMl8/zbeCyHywla7cbLmuKgMTKNZfSQxh5IKgBI
	 TMpKr/P4j609hl4jNtyUOl48RTc0xMO8H42Zwh1F+CEWg1uF825yNdUXDLGKS1T24CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Subject:From:To:Cc:X-Mailer:
	 References:In-Reply-To;
	bh=Aqo+DVuaXFS4Q7eo5zDl/26rBM7MpmNIYml37TaSZCE=;
	b=0dgRGLetX9fC26el0jZ2K4eJiD7D4fGOaL1PMXdvIliXM8xJocdyE2bQPvNszrJlvuvn
	 9Bjjjc8A7C070VED1oYmZMyA2gjfA3iZouuoPF6keQ0kS8oPCkY159C3ky5QAAUAPBI20
	 XqP1FJsbhOPyDR9N7BLGFXERFWD8/G7MvAKPtNSka97rmC6cGaQjvzzBxa+ks5LzVfywj
	 HOemNyRbzaq0pqVkvXR4mvZaDbztOg/q3fIoGckXZ5FnIHh9kYsfvEP6zttmgKqgzgk5l
	 MkZFDiGDS/dqk24H1OP9hldHZnNzLSZqYLiX1LDrv55fjtn3R2UyqLiAzUuwI50Cmew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oFZz5MH2;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE306606A321
	for <linux-nfs@vger.kernel.org>; Sun,  6 Dec 2026 17:23:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE306606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oFZz5MH2
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4aa5833c263so1946445f8f.2
        for <linux-nfs@vger.kernel.org>; Sun, 06 Dec 2026 09:23:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796577787; x=1797182587; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Aqo+DVuaXFS4Q7eo5zDl/26rBM7MpmNIYml37TaSZCE=;
        b=oFZz5MH209YoDh843k+KiInuJbpooJYqh5iHAUbuOWhAz5QO09ueTkgOfBlz0lXjQN
         MvNdJRLTZD91uT9oWO9UydWZiO3e51krr7BP2xcmATfOZmz6weGJKdDygVMAnnMTtwbf
         0SmD0HDJIeyEBeVcLSH2wqQ00sDBnNOMYd+RA6MclBr0yqID6vMM3DPX4eBxqv6LuEFx
         oSdN5M2HKUbHXw51UfVlPde4jEcP+YXSnFREJBDg9O+1zmTAh9lp6fxbgFLUb8WRihto
         Mkb5GNVSSkAJz+azwIndApBryppc+pg45K+wI//gujVloqUoaBB28B3RfTYVCQp6PX3/
         gC3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577787; x=1797182587;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Aqo+DVuaXFS4Q7eo5zDl/26rBM7MpmNIYml37TaSZCE=;
        b=AWiOVvbhd/Cq+mTayq7Qi7IOTZ2ufoJE4lFoZEwGAeZatmRUzMMDV1rQyymUuIBkp+
         1DbUIENvJWAenVXcwviY0iMU46OAG7guyyxB+g+uEy7VMHGi9/qULn6mXW5Sh9aH5x07
         A0nYLnol7wWPh0/7ujLBF5/zMuDgABXd7YXgGP9lNfH18uy3RNKLfOfi01g3VCTXVywa
         dp0c4+uGMfcn09D6FvOtXY7mzkzh4StCUF/wvHpWptqEDa4sW/9Etk3sXEIAWzk0injM
         WopqnlEU75NOAhNNh7V2vcE4pzFmKGDVJhlj9PbKGVLgZ+EVHT2TVDNEPl2pcTiZ7oSI
         M5Gw==
X-Forwarded-Encrypted: i=1; AL+hErHknybvSa3vIn6EuyOjn6x/ZWbvv7Ou0rz3Rt4bQOpgNxenOt4uRrrXnIRVICmO+bhNagYm0Iuc3Go=@vger.kernel.org
X-Gm-Message-State: APuU4Z+BvSwaNzJVpLLxCbpTnAhfw0Epv4LGnNfrKqCIaMaYalOiEeTd
	xF4mRIeRwn82QCbHtmB3E8zxvg69TmMjY7qvJxpPxQh9s4zbYgzLgAmf
X-Gm-Gg: AZFdTZe8a6oyk6b3t7T/wbVJ8W+UWNZreVCcr6h6Hh5IVLoA2jUb4CV5H2RJ1rzHY8T
	jpRaIdNdF3vFwzcylpqEogukQjLlU8Gg7rEMsYkG7Mbeum8dCSG8VHJwZKAGHGk0S3hyEgHqCuy
	16TkbTI9m4AbXezrs8p0WGXo2nlj3dXmK/6l8Ve1ZJBfaVC9m50iu5zyIEnJdceHEuG0K781u+j
	EKplttVeFOwV3CvXSM0DffPBTjr5SKYqgYu3+8Ta6P0Ai39jspQwYGJ68kSgU0pPC23LOYtY1DX
	0GFxU4fiPUkfy96J1YyKzKllP5PDSiD81+PiOZxKxxJMfDhGtlJOX3FnMaA/FEXnD8qENfDWx3K
	UKPSPWyMMLCRll85LobX+ZlS5B7sHVgHmv3LLW+c46y4lcz96/hVDp2beQ5rHlJ1MNJfcSzepop
	fnQU1c5JZewSQ7mg/wFfZ1O4JyxSRuaYiGzwp9df3Sjo6rfvJ5LRzyEgxlUwduezLa69Zc6oxn+
	jLR5D8+FLHVzGLBBghoR2oFtIeQlemlyC6WyH+UmHixnHCjrVIB9+eqUiVjWYyOJIygUk0IcHZw
	DhzN2pmUNu9f3bomcB7O1BmMOA==
X-Received: by 2002:a05:600c:3e07:b0:4bb:6ac0:6dc1 with SMTP id 5b1f17b1804b1-4bbeb6eedf1mr153096905e9.2.1796577786970;
        Sun, 06 Dec 2026 09:23:06 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17c68f0sm91720495e9.3.2026.12.06.09.23.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 09:23:05 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=668a736fb5304f833f0f1bda70cdaf39ce504a0aaa4672d0ee6520d1fff1;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 06 Dec 2026 18:23:01 +0100
Message-Id: <DNDTO6YS9LR8.2DZY6RHDIK14T@gmail.com>
Subject: Re: [PATCH v5 08/12] fs,overlayfs: add fileattr masks support on
 get
From: "koraynilay" <koray.fra@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Eric Biggers"
 <ebiggers@kernel.org>, "Theodore Y . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim"
 <jaegeuk@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Christian Brauner" <brauner@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan Kara"
 <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J .
 Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
 "Miklos Szeredi" <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?=
 <pali@kernel.org>, "Lauri Gates" <lauri.gates@gmail.com>, "Christoph
 Hellwig" <hch@infradead.org>, "Dave Chinner" <dgc@kernel.org>,
 <linux-btrfs@vger.kernel.org>, <linux-xfs@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <ntfs@lists.linux.dev>, <linux-nfs@vger.kernel.org>,
 <linux-api@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-unionfs@vger.kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261205142411.164484-1-koray.fra@gmail.com>
 <20261205142411.164484-9-koray.fra@gmail.com>
 <CAOQ4uxjAnmyUak_MqGdRP1yGM29exm6UaK25vBRfXfTXerNVaQ@mail.gmail.com>
 <CAOQ4uxhyGgr_vwT=QaZ7-1r_PLuCQm9538dzO1yHpEoEkz9W_A@mail.gmail.com>
In-Reply-To: <CAOQ4uxhyGgr_vwT=QaZ7-1r_PLuCQm9538dzO1yHpEoEkz9W_A@mail.gmail.com>

--668a736fb5304f833f0f1bda70cdaf39ce504a0aaa4672d0ee6520d1fff1
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Sun Dec 6, 2026 at 6:11 PM CET, Amir Goldstein wrote:
> On Sat, Dec 5, 2026 at 10:42=E2=80=AFPM Amir Goldstein <amir73il@gmail.co=
m> wrote:
>>
>> On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> =
wrote:
>> >
>> > Add transitional get_only_masks selector in file_kattr for filesystems
>> > that want to advertise their read-only mask on GET but don't want to
>> > receive masked requests on SET.
>> >
>> > Use it in ovl_fileattr_get() to ask the VFS for unmasked SET if the
>> > underlying filesystem returns masks on GET, otherwise ovl_set_protattr=
()
>> > treats fa->flags as the full set of flags and clears IMMUTABLE/APPEND.
>> >
>> > Signed-off-by: koraynilay <koray.fra@gmail.com>
>> > ---
>> >
>> > Amir, is this commit message correct?
>> > This is what I understood, but I'm not 100% sure.
>> >
>> > I wanted to mention the actual bugs fixed, but since I haven't
>> > understood them that much I didn't want to just leave the robot's
>> > explanation in the commit message :D
>> >
>>
>> It's ok that you framed it as an API patch which ovl uses, but in fact
>> there are no other users in-tree at the moment, only a future one,
>> so we can frame this the other way around, as a property added to
>> solve an ovl problem:
>>
>> ovl: do not accept masked fileattr set requests
>>
>> ovl_fileattr_get() reports the real inode's masks as its own.
>> When the upper filesystem supports masks, the VFS would send
>> overlayfs masked set requests, where fa->flags only contains the
>> flags selected by fsx_xflags_rw_mask.
>>
>> ovl_set_protattr() treats fa->flags as the full set of flags,
>> so for example chattr +d on an append-only file would clear the
>> append-only flag. The VFS CAP_LINUX_IMMUTABLE check does
>> not catch this because the request does not select APPEND.
>>
>> Add a transitional get_only_masks selector, and set it in
>> ovl_fileattr_get(), so the VFS converts masked set requests to
>> unmasked set requests before calling ovl_fileattr_set().
>>
>> Reviewed-by: Amir Goldstein <amir73il@gmail.com>
>>
>
> On second thought, after seeing your answers about failing overlayfs
> tests, I think that overlayfs should not report masks at all, instead of
> reporting the masks of the real inode with get_only_masks.
>
> The masks of the real inode do not describe what overlayfs can do:
> overlayfs implements IMMUTABLE/APPEND itself in overlay.protattr,
> does not allow changing CASEFOLD, and before copy up the masks are those
> of the lower inode. This would also take care of "bug 3".

Ah, nice, thanks.

> So in ovl_fileattr_get() something like:
>
> /* overlayfs does not support fileattr masks */
> fa->has_masks =3D false;
> fa->fsx_xflags_rw_mask =3D 0;
> fa->fsx_xflags_ro_mask =3D 0;
>
> This should be done in the patch that introduces the vfs interface.
>
> Then, this get_only_masks patch keeps your original v5 commit message,
> without the overlayfs part. It should document the future user f2fs with =
a
s/f2fs/ocfs2/ ?
> link to explain why it was added without an existing user.

Ah ok yeah, I'll add the ocfs2 thread link to it and move the ovl change
in the vfs patch.

Thanks,
koraynilay

> Thanks,
> Amir.



--668a736fb5304f833f0f1bda70cdaf39ce504a0aaa4672d0ee6520d1fff1
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxWZ9QAKCRDmj22qf5IG
XKHvAQDeWJtbFhcRcZoW4YB1TcDe6ZVF9U188dhuJDwf85VX3gD/UKv9OPF7qIIH
EuDLyrIHxgRrI2XSHrZh7zleG0xfeAA=
=sGcO
-----END PGP SIGNATURE-----

--668a736fb5304f833f0f1bda70cdaf39ce504a0aaa4672d0ee6520d1fff1--
