Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123839;
	b=le2UWGsGcvc7zKckfZJ/PjHb0CGF/lOUmrBY6cHH6FsRCGzag1j8x9N0NTj0k0YIa3SO
	 T/+uOE6XoOjGG6MvmvYf653FnN1BAaO5F49LKZ/MzkWwOfE1Oeg46mkyuh1WI8Y8wAU8h
	 b9JGzBK0e/etQdzxMH1H633n5sclmYOgpGQRyhJ4Q0Micks8N3t/ky3SineYbxTOS4Jbs
	 uWm7fGJn7vOHxCElI4ORal+zAQyxgV6iHnDrkhjZHlGG4WX+ceBRV4J+Oe967S1a9Ed+r
	 PCxWqf8+Y/XR+QkWLX0OD7I9d4ilQV9NPNY/a9NseRNV0qtqp3liYE51Yg92tWsyZMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123839;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=s1p+hqN0vF9X3ujvO9+6xM5Ot0qfySw4FasEc0kbPIU=;
	b=3M3ddCyfKs5rWkL2gCeybTYjTkPvvvxZbeUrwLSZt1P9rJCdkdJ9TWRo2UvCmXEr5I/M
	 y1MCcGJCO4YDV+rwMMlYfFYQBgBKLFzQWl2YA3vALbOy2PUy3Ot0as2vomLskkJvvTEdk
	 Q28yZd/2k9ZEINcdqvzZQ3aNtfti0D3q0lmQcrc/lgmxjjMalHbs0EIT8mbp26yH1klqA
	 TTO6Rl7XsDMbgg7HD4/f9JRDD2Lc79cEjD7pHw5Dj4ICRpgGVvBta0/u21YpWEfeFG96T
	 WzQkmPREHpdGJ7abwbbuzXosjjb6f+1xKZG8K5D3DWEn/yqsHUP6Vod6vmugL3z7d+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m3cWGpj4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE46C606A320;
	Tue,  1 Dec 2026 11:17:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m3cWGpj4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADC141F000C1;
	Tue,  1 Dec 2026 11:17:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796123838;
	bh=s1p+hqN0vF9X3ujvO9+6xM5Ot0qfySw4FasEc0kbPIU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=m3cWGpj4aekCXWXhkLe5Lm2rhwKptD8zmUqk2QGzGOaDSdKxl0QJ0cvpFc9LyTqQ6
	 b/CVaA7hEUXmEaGH6Fb8m0sFRgPPzxq5QTwC2iK6L1VOs0k1y+GWAtWXEdE/ptO9Xs
	 Cl8GcgGCq010rMmFh0ts5oyBD2OZ/CaJ20ttut7V94nKkhWiZpz6rqObAPIm+H9b18
	 5q8V3HRIgnnTjndhIaUoebzi46M+o/sQ8jy+d2iYSV9JVq4D48vGC+s45IC+03JL/q
	 NSur6IlSX0GPXAqbHJr/S49lHt+ux+Q2kQfkGlzPWP0NYzGfTII5V2LRIM5GIGwzBP
	 zW5QmzJFTDXAw==
Date: Tue, 1 Dec 2026 12:17:13 +0100
From: Christian Brauner <brauner@kernel.org>
To: =?utf-8?B?0JrQvtC90YHRgtCw0L3RgtC40L0g0JDQtNC30LXRgA==?= <adzerki@gmail.com>, 
	viro@zeniv.linux.org.uk
Cc: Jan Kara <jack@suse.cz>, Mateusz Guzik <mjguzik@gmail.com>, 
	Theodore Ts'o <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>, 
	Amir Goldstein <amir73il@gmail.com>, Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
	linux-fsdevel@vger.kernel.org, linux-ext4@vger.kernel.org, linux-nfs@vger.kernel.org
Subject: Re: iget_locked() reports -ENOMEM for an inode that is being created
Message-ID: <20261201-advent-fahrkarte-zierlich-b5b73df9e312@brauner>
References: <CAF-fXycihpLa15gOKJqx0OcXtv657e-Hr2Da97i-3=BdxCacQw@mail.gmail.com>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAF-fXycihpLa15gOKJqx0OcXtv657e-Hr2Da97i-3=BdxCacQw@mail.gmail.com>

On Fri, Nov 27, 2026 at 10:06:46PM +0300, Константин Адзер wrote:
> (January 2014). Would you take such a conversion, or would you rather
> handle I_CREATING differently?

Sounds ok. Your mail never made it to the lists because it was sent as
HTML. Please use plain text.
