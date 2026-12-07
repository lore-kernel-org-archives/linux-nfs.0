Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796684336;
	b=HS6i8SRCivhwITkQ0EiirFsB48G87GLsrgjVhysPmi+G5FWVZqI8OnsM9rEBL9e/Dnu5
	 9P+I2Y25hcN9TL1/J2f6a8VqvDuJFspyOkO8nsIFf2E4W21MTXkpLChAvhv1cXBMYolqE
	 ZU2CimhrY2FLI6kDGB7O5LkUMSENEBv3azyRN5h7dIWZv70Tf1SQ7G6GB8OtdgyuqO99T
	 XAXwNuaJWLA9t+fCC/kvCi2H+iVSe/K0fk3CGhEHeW0WgCvys/CKM/jAK69QohrkLZpwa
	 z4JWDUNI1MAWqHgtlBM+0FN23J6QFGyieU2FOh2kktDmxEG+XVeokEGmyRwD7fe5DFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/ezKzxcDU3AMsLZV12cO1dD3HEgQsE6oJdAbnAb3dG0=;
	b=ac1lBay2wmdzjrFjP5vke3fpLi0C/wsDWazr4MSzlfom02s1wvfKBTlmItmvIzuhqoeF
	 466/stD3FFSnMbU0YdEX/M/gBbQFRjz10zxXHsrxRnOabbzEeGtB6gVUzZKxe/IVUH0be
	 tdKhKMoCeVFsQ9W3EhHqEVaNixf5Za6orggkhAVRkzyRkdQzRO8hvkn9b5a5UYh+SAcIa
	 kuR6zE7gOE9xbu1LK4QXgRN7ym4zO8nMGwpOS5+zIj98tpbL1OnmmvimmuRsjS8olC2mj
	 q1P3YsWoLKhtny2KywhHrKAjVdO8VoJ8qylGapmbCFLy9LDkpa0ukOlMY3qUxlQLTbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UBVHVJvQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54CB6606A32F
	for <linux-nfs@vger.kernel.org>; Mon,  7 Dec 2026 22:58:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54CB6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UBVHVJvQ
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b8a1f59d5eso4861635a12.3
        for <linux-nfs@vger.kernel.org>; Mon, 07 Dec 2026 14:58:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796684335; cv=none;
        d=google.com; s=arc-20260327;
        b=nhYDwqrW+WaVAwC9WUTBP+c8r8Db5zq7WomQA+GZT8FNfe3dzyW2Jni5+W4nNBFei/
         3Re/mfcg/iw/2u4f7brM2etMRWt2LjwWUQA6lnLColKmBrxlD1SE3JUWXJvdpCMIqzzs
         DpSTfXjHIF3U4ZK9RT2Dxb/5OGZ2iVmuLUI9t7kBKqQ0O9t8HNq5Uyp6QYYAXRbLFK1B
         Uo5mGODqppNn+8jVWOjVGARMVofsAQxB4oy9inhfrYMsaSqdI0kW6LC+6G2gm4mgEYjV
         8BKHK8oK7GTk1fqh4rEpzpbA4MgSUaQpu3UAS4mei0vHHGLG+DZqv0oxqQRKVEo+CRc+
         zjYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/ezKzxcDU3AMsLZV12cO1dD3HEgQsE6oJdAbnAb3dG0=;
        fh=ghye55Ba9Kub657WJwmS7WeEj8nDsCI7ewqg3OXN1Rg=;
        b=Zs6TEE5YjvXEc1mEEKRdVE8aQFnjI0q20QafdsJT5scP1xUzKfaKn2zLbRcU2RV5QH
         PLKLKXnJTcq+uR4JDHmXWLVpjv7iDrTar9qVloVZBRPVH2QpBJkQSQCV0GsX9ybASHZq
         hwymA7Mhb8oxdBbfHu+ifatiTXahVNHMscTQANVdLBbgTgN3U76Q976EXPOBvxOOhffb
         UlQx0CpYBKmv377GsMy6X3Zj+n0noH912/BE0cawE+6GaDe8CeONoW2rovA2mDG16UA4
         l4rYrvbyyyaoq5Kr7+oWndEF7H5fcpYgbaoxcf4gQTBVLKwdBdYOZWuQo5BLnlmDylWP
         S4SA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796684335; x=1797289135; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/ezKzxcDU3AMsLZV12cO1dD3HEgQsE6oJdAbnAb3dG0=;
        b=UBVHVJvQkTDbNLTW6ciKWSB9VmKcLSxwRV3dKaJIzqT3FqKGKVdYDa+IcLyunE+dA1
         DxPT1Y6LKVK5hPLNcj0RsggL+oUmoYnsYNJXS/Q4+fNFiTCrmz2qwYGwuysL2+T9D1jD
         DLONLla/YXVJGVeN5qkO/NjwqeHwHkYEeRp8hY/+9Nvw+s0o538ZsdslGFNB+mrw4nlK
         ZpQW/HI/+eu4xKT5G4/cmmz+Acd7DGCM5ASdOlp2eNVkYB3+6tRe33UICNr7shHWUOne
         TcSNXAWI15ieM9KNNdzWptAIkkl9/b+wvbQkTWMbBLbTPBjgajZ38kXwJbVfGrOU6v5I
         14Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796684335; x=1797289135;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/ezKzxcDU3AMsLZV12cO1dD3HEgQsE6oJdAbnAb3dG0=;
        b=XRggO58aoScImqB5sRJIQfwZXsu35q4uNMH4DAqUCFJR/w/CGCKHdtTb+jxN00HUI8
         hpW6aBVUqHNXeot+NuZIyGoo96vPH5Mus5BW8c0vhHRT5b+pB3/m1ALeAHuLmgn6kWIX
         JFd6KOAuGzvZ5iX1nSnJkvBe2afJgMSLwIxMJr2LENLqAGmpRu8xwd6txtDP4H4subJU
         E53lPu56NxvMXPlKfMfis7CsRsC8t1vqmsGnU3agWG47vr9YYxr55vCH9R9DxARpx2hg
         omGLMKa1yZaCoUIb1zTf7PSdn+ZVCOaAAsQkv7UsHGD33tVvqoQX6DTnU6BTJBnyiRR1
         IFMA==
X-Forwarded-Encrypted: i=1; AL+hErEkitfOkRYkdGKqeS5guQZccHszehRHma1Kis8lbiOQbUXQnHLWqPc7JTwqZp+l0Ek+JNDFtgx6Zo4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/3EoFlHfgxyyISco4kOkyNJUm4DdPGVj8MrA/fGI3/TzeVElJ
	hGFzPu/CJb6/xRQfYn7rOhb+BItuMIQncZrohSLeAyc98sEnGO8YExZo6t+lSUjMo89qi+HcYtn
	UOw4cZ4IWxuPsQTUwKi9aJrwJrZoWgj0=
X-Gm-Gg: AZFdTZdFfPqivaweiQgy9Gkky2CYzu0BxqUrWv1dJ35oxbPhOxl92j+YXG940GwYVaD
	KyOmv8vVBxQBYIFucHVTqCWAvrvXlEOmtr0jH7fw7tawefi1sxaI9qrKYM4+pPaGINsITky98je
	CgTl3XZHlsp52ekoT2yKfDqg06HD+hD0W1Cefd+J9N1mT0O4quDEvYOBjZEG/pVlQvETrmwLKVn
	MI1WLbSvyh8KqD79yaL/H14cY8OLrMSknZ+hIGQuNNAWdveglxRUpD8MbEDYO/k5HKwXgPdYeac
	mj39fEeWBQuNPowDiu/IZvRrUuVaLIbYWUPntPJZpdJ0Kl+88D/J26502A6J0s2tQ2J3KggO1w+
	WsdLDNPjjZUxkInuCZS3c4tf7jgvUqPycppUj4ZTQblTATisJekt3AortPRnTipdUTc9AWw==
X-Received: by 2002:a05:6402:4505:b0:6bc:7784:9499 with SMTP id
 4fb4d7f45d1cf-6bcc1142942mr6830383a12.38.1796684334319; Mon, 07 Dec 2026
 14:58:54 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-4-koray.fra@gmail.com>
 <20261207213003.GF1010416@google.com>
In-Reply-To: <20261207213003.GF1010416@google.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Mon, 7 Dec 2026 23:58:42 +0100
X-Gm-Features: Aa3M54oANVqKwkJCPLy1rTUUK1Zn1a76EnfhQKuevBh3L_Rik8WHgOTuqjOSVwQ
Message-ID: <CAOQ4uxhUFZXKFn+OY6m__D9_dMxpW3Wn25Zh3Anp_4673ar0fw@mail.gmail.com>
Subject: Re: [PATCH v3 3/5] vfs: add COMPR/ENCRYPT xflags from FS_COMPR_FL/FS_ENCRYPT_FL
To: Eric Biggers <ebiggers@kernel.org>
Cc: koraynilay <koray.fra@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Jonathan Corbet <corbet@lwn.net>, "Theodore Y . Ts'o" <tytso@mit.edu>, 
	Jaegeuk Kim <jaegeuk@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
	Jan Kara <jack@suse.cz>, Alexander Aring <alex.aring@gmail.com>, 
	"Darrick J . Wong" <djwong@kernel.org>, Andrey Albershteyn <aalbersh@kernel.org>, 
	Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 10:30=E2=80=AFPM Eric Biggers <ebiggers@kernel.org> =
wrote:
>
> On Sun, Nov 29, 2026 at 03:42:31AM +0100, koraynilay wrote:
> > Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT to be used in the vfs
> > _masks API upgrade for fs/ntfs ([1] and newer versions).
>
> Do we really need yet another way to request the same information?

It is not really "another" way, it's more like a different API revision.

We created the fileattr vfs api and later the syscalls for standardization =
of
features that different file systems used in various different ways.
This is one more step in that journey and it came from a need that
could not be catered with the existing API.

Thanks,
Amir.
