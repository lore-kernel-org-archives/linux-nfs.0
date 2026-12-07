Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679006;
	b=V/tXCkHT9r/kq3mm54LSGL6n9Lr6TvNRsKIP87JkkaQKmZunNOEjGoEzZsoLshYpxFZT
	 J3O486OiEHfdyIKQyzmV7DHd5ZHBKdwYfb8+gcyaOZHSs6hRGP7fxvIQYnTykIAOBNiGO
	 Y3KVuKFFouRc94cTUvUEeP2HNc/DDg0TAwwJTMbNS60OE+IDeMszZffQeeRFz/VTG+v0J
	 ovsFxqgYn34DrEDU1yB6BnhKZgK3+QMyjIBVDoCsrJCBojfa7NHHK8u1ThJf3WdKmmgia
	 x70jQB9mJUWy7Otm5h1YGoHO4RC4w89V7REg3D6B0Ym2aklIoKAvG87PKEvjmBAsofA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679006;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NJ4C4+EaOyUEqYyWSWmYnQIachW5NDtWE6YO49ItyLE=;
	b=Lj3IIUTJUqRQa9Bg2olEtDyZHeqokgbBfBhTJrvKm99KMyBXbXn5rxeUuNFnPwf+ybkQ
	 v3XkHsvMyP/dR46m0k/oLKOvbikOvBjHHuO9/nmGxhdxjdLABdBbOWpyJo2IZwATmiOw2
	 /uw46j/1UBBTRyaQcRAze2+XvTQw3v0PEebs9rxO6T6/awqBwNbEXc3C3VxFKRE4MbaKA
	 uJ8pnF1WCDBnGrmbjGJFTw3b4y/yi2zmJ5eAB0051BiLf5+4RgU1jsERRgJFx38kdEIO3
	 hLZ6bPEV6t1wO5XfJJIMyUKtwF4xi09VEW6SR2QL56OQQE1dbrExlBr2SgIFPh7YLjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wy3Fj1f7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18A03606A687;
	Mon,  7 Dec 2026 21:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wy3Fj1f7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 838ED1F00A07;
	Mon,  7 Dec 2026 21:30:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679005;
	bh=NJ4C4+EaOyUEqYyWSWmYnQIachW5NDtWE6YO49ItyLE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Wy3Fj1f7OajTkdKkbo2kHtq28CWbitIqojo18zotz2UYt+LYbLT+1W1yadQKQd4El
	 n7DFdRoPOBjYYXycIr6xxzx6FfXQkmrcILh93RpduGM00Vset9SAMHm9UA0o8qaboJ
	 xeQ1s6D2PclcNmx3X49FFFb9js5NNMlEywWVqMFVHpk8FwQ5zCD7f+QdYlgKVSses+
	 buKaSW2huEgkqMDwpOkMHhcOs2quHSMrxFTO3MT2Q4HdxeiIIiImirJZSKum9TMsBd
	 qNsud4xX3CdWPBS6Z/4hrbYE8yjQEawzqbhCjaX/1Y0nthRc0w4XnBNOMbwOTI1Hoh
	 EgTk1TJk5qblg==
Date: Mon, 7 Dec 2026 21:30:03 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Pali =?iso-8859-1?Q?Roh=E1r?= <pali@kernel.org>,
	Lauri Gates <lauri.gates@gmail.com>,
	Christoph Hellwig <hch@infradead.org>,
	Dave Chinner <dgc@kernel.org>, linux-btrfs@vger.kernel.org,
	linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, ntfs@lists.linux.dev,
	linux-nfs@vger.kernel.org, linux-api@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Subject: Re: [PATCH v3 3/5] vfs: add COMPR/ENCRYPT xflags from
 FS_COMPR_FL/FS_ENCRYPT_FL
Message-ID: <20261207213003.GF1010416@google.com>
References: <20261129024233.2361718-1-koray.fra@gmail.com>
 <20261129024233.2361718-4-koray.fra@gmail.com>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129024233.2361718-4-koray.fra@gmail.com>

On Sun, Nov 29, 2026 at 03:42:31AM +0100, koraynilay wrote:
> Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT to be used in the vfs
> _masks API upgrade for fs/ntfs ([1] and newer versions).

Do we really need yet another way to request the same information?  To
check whether a file is encrypted we already have FS_IOC_GETFLAGS,
statx(), and FS_IOC_GET_ENCRYPTION_POLICY_EX.

Also, the proposed documentation for FS_XFLAG_ENCRYPT also says it is
for fscrypt, yet this patchset makes ntfs return it for NTFS encrypted
files (which are unrelated to fscrypt).  If it is intended to have a
filesystem-specific meaning then the documentation should say so.

- Eric
