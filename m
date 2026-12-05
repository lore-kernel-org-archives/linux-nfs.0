Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796506986;
	b=yreb1ku1b0zEHJj6Xk9vIFb3URYmA0pBE0nIjL+BGH6XuoQqL0FHbKiBtqfy+lT7pTdA
	 yQz8K6QReWGeSYrbJgM5TnQ8QJh+V3k1ja3il+51l1ZIAaOCDfj1x+6o3LObNo2Rocdp4
	 bhrOGdKLzE0U0k+WqDgNTnPYsJi+6P7Ii719vdW8oz/oUtehVOT0VfMsP7sKM0uvDwJOI
	 Qsyuujom0e81OMfLPGYEdPHFm3LrtkanbKeT/humYmHXMfYTu0Bj0W0trFGbJcGAUHB3O
	 /YAwbXGSLWil8UbFA9bNODlVFnwFrPHoYGdFst5fkbRO7f1IsoQzCUP1TAdDieT9iJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796506986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zsPS40NuOWRIP2FAhsMaA7fd5OrvGOiKIw95K9rzESE=;
	b=y1MUYJmyBL9s40Eq6wJshj73dCcwOuNd4WWOs/WKg/YIe9aKgnTavsHKFAs8MQc9kVfE
	 ip9bM8zY7+ErWXBF7yBeVMlA6u+V30zqUsf7/jzt0ZxGZQPvcgzN+2lIJHmnxImWWOQVO
	 6O9W+tMQqSp1+Jn1GIxnnuChhQp172+Sh5fpU3FIXurSAQapvoB3Blo5gYPT7I2F8yiaT
	 97KDQMfXJTh3ufrL9rRviNLDTUm117CYyQAJGfW/sVzUjgN71ssVDg06W2wyOHKuaa26q
	 lwkSIvh4ro7Ubf0uL8ZUlIgfjHdltULuQ37AaRTE670JVjrndJF6pJNr8Fs9i56g1mQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RhxyS431;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84660606A332
	for <linux-nfs@vger.kernel.org>; Sat,  5 Dec 2026 21:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84660606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RhxyS431
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso2522580a12.3
        for <linux-nfs@vger.kernel.org>; Sat, 05 Dec 2026 13:43:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796506984; cv=none;
        d=google.com; s=arc-20260327;
        b=FAgD9zcVKs4aBd784QBeX889yVJnePJz09lclxgEdJCPVfTZEsg+0OPyrgmtGQeqSY
         6+c7NCOp1fDg+y+Eqm6BkcUADvdP9GEPwnVrRrt2wHpi/SaKoJNWJuDphPiD7lytEoxp
         PpQmzMZ0TPHlx6SQ5oH+7QIzxiLa15GvF+9XLRqwI5p40KGBC+BUKtsc1VRCGHOCibjr
         lMtlObdptXNtYYIAKU8Dtsbmp7YUMthDlyKRIH8WIQPRG/eygS1putT4Vz18OpwOi9AH
         Rb8jOzaM2+3WQ1Hji9oZPn1ODxE0uGQwKgJThULCH21ubA0fJY6aQYAV+EJS8Lk+Gt5A
         Bn0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zsPS40NuOWRIP2FAhsMaA7fd5OrvGOiKIw95K9rzESE=;
        fh=XEi1jyBMWBpT9FBd4RtR/YXxfsbPp3fIHD+dxzzdTBo=;
        b=oEqVPd/yk9DJ8vkWDL9AKnqXnehmaywm4w9HJGU57rosuOrqd0iSzufPv9Gu3vMZU1
         +nRjZchy97tSOnWACgEjuSSe0Ni0weJweG9bfiLr8BQuZ/OavKxODmN/9+hiNcyA5h5v
         mUwglD+vABJT7OsTkIHR9z0koDBXFX/uxpiwhDFXoUN23C7Lptm7p6tjCB2Az4p5Ty5w
         F6Ve0+t5yNzdCnyX6+xA2vI5O6rwt5OshWbQS+xGEf1SCxFoz+ZoVIYV3fvwW/T/YOqb
         ME8xTr6h90XzEiL1Wkffnr4oooWRnu8cee7DXSVc2DX1lhnYoDUHEOK+kik8+Kmw6STZ
         uqjA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796506984; x=1797111784; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zsPS40NuOWRIP2FAhsMaA7fd5OrvGOiKIw95K9rzESE=;
        b=RhxyS431yrkt/VPjJ5sgrWdnOMziZQ9+4gF0qNzQ4oS74QVOc/p9t26Ub8ggoKC8Jj
         ihubZZS8B5r1ZINrKzAU2mT0623o/XF9xqsFxDVrm8mDz62rNJYgIvRb4/gl0o1JJXrB
         3hNI7dO/ByPAxJJPv8+agt2GnBl4tQ99wyMl7kwbw+ZAUkmLQDhPokKqBfiELR3khz9x
         cRney5jSgesMAfWdjgFu90x6okJWYTfIpr3Eh+iSXwoDZYV00aaGA712zQ9t8PXgomhM
         swIS5MxcB57CHD9MmGBnEQFYomvQSzyT9PZ2dpHAQ9yfpFJOT9jVQIRb/7azyWjvZ4ZJ
         /yRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796506984; x=1797111784;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zsPS40NuOWRIP2FAhsMaA7fd5OrvGOiKIw95K9rzESE=;
        b=i/yaFe0FgoUCzE56CxI6FSraKTHyZ7eRl2ebVQamC5Pki7EbGSrHy9dCxguaTiqi+v
         /ifM2/OlZtXttWDeb5frOaWn7svLhunG5awbJV5qbWTT4xpJPBXMA6drJKKud0s28ULp
         iUvuLSXHgaiWNKspwHN/8DSCOoLDV2zJGosQ4C9kQr+p1Gtm9mB0mgOfYsD0wha2sh3a
         XzW0g90DLbqO/ejjvm4aTd5m1Us62A5HFrHLytFDDeSSCsD5vyUZX0DUnqUROZfXLnlD
         UNWv0HK5NR1o+J+pfPj4A1NimGWKUsDhrpFR2wfrzNiRqR7d1cxPYMgzSnw91iWyhwNd
         ivOg==
X-Forwarded-Encrypted: i=1; AL+hErF9U/BiqpKBMHgioJE2U0NDUrCmYy5n9MlIFe8xo4H46rq9P1EqcRtWD720oYG6taGsW3RG1Lb6bHk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdtlSVtitvIokN46faMLDBYXv03SE4gHFV4syzTXNKkK5FDIPY
	SoVgkLgXZuyPH1vGN2dWOoW+RsCM0j2bHQH2XYoowjSD//Vq7n4IavTy3I5TAwOQXyQsYtxqP/9
	ttVoA3KqdIAcx2DGVKFuGUJz0B7ePyxs=
X-Gm-Gg: AZFdTZetU6KWd6piXABiPQHRq2FlQDnztJG4zolgHlL+dA/cVxjLtmwrP2WoiWARsjx
	tyHswd9hpf7y6kueA3zR/DkNg1JnOwqjZ8csWwWg7kvYhIeqrzE37nHP7kgFoupKtSgyy+3IOS3
	i/ITpsVSXgThNVQCOTyZE2lZB3qB4rbXhdsb6dQoWAaKoeVRxU+mW34nMf97Lt+MzHY9WQOsUVr
	MFuMBGSwSOZlYZDESGy1JJAmfGJVU0Y52cb/xh/i7cS98miqBVUCF5miQWFwnCTgBEAXQFiB37T
	WIYDNDWeaAzwgbaygppShpB2nbal2GIsuMG+JluSVAbnD8lSjUMZkK6+H82/mBPu9qyw6Me+d/Y
	sTkLtZecg/U0bfQcf9nruFN3nFMWoQ3yeM5WLlZFi3pfxyxOaQvAe6uLxWR4kUB3YjNsyow==
X-Received: by 2002:a05:6402:4517:b0:6bb:64cc:b96e with SMTP id
 4fb4d7f45d1cf-6bcc1d0acf6mr3938335a12.7.1796506983647; Sat, 05 Dec 2026
 13:43:03 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-9-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-9-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 22:42:51 +0100
X-Gm-Features: Aa3M54r9SCAbIN57tojYKCUZjFcHZbMDDA--p68PAs-JgJYlOcZUxSHBJ103-JU
Message-ID: <CAOQ4uxjAnmyUak_MqGdRP1yGM29exm6UaK25vBRfXfTXerNVaQ@mail.gmail.com>
Subject: Re: [PATCH v5 08/12] fs,overlayfs: add fileattr masks support on get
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

On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> Add transitional get_only_masks selector in file_kattr for filesystems
> that want to advertise their read-only mask on GET but don't want to
> receive masked requests on SET.
>
> Use it in ovl_fileattr_get() to ask the VFS for unmasked SET if the
> underlying filesystem returns masks on GET, otherwise ovl_set_protattr()
> treats fa->flags as the full set of flags and clears IMMUTABLE/APPEND.
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>
> Amir, is this commit message correct?
> This is what I understood, but I'm not 100% sure.
>
> I wanted to mention the actual bugs fixed, but since I haven't
> understood them that much I didn't want to just leave the robot's
> explanation in the commit message :D
>

It's ok that you framed it as an API patch which ovl uses, but in fact
there are no other users in-tree at the moment, only a future one,
so we can frame this the other way around, as a property added to
solve an ovl problem:

ovl: do not accept masked fileattr set requests

ovl_fileattr_get() reports the real inode's masks as its own.
When the upper filesystem supports masks, the VFS would send
overlayfs masked set requests, where fa->flags only contains the
flags selected by fsx_xflags_rw_mask.

ovl_set_protattr() treats fa->flags as the full set of flags,
so for example chattr +d on an append-only file would clear the
append-only flag. The VFS CAP_LINUX_IMMUTABLE check does
not catch this because the request does not select APPEND.

Add a transitional get_only_masks selector, and set it in
ovl_fileattr_get(), so the VFS converts masked set requests to
unmasked set requests before calling ovl_fileattr_set().

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks,
Amir.
