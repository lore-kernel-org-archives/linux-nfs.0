Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445865;
	b=F0Xn4+aay7SUPel85be/mb2s/bLkuv5CGFKOXb9ceNlSzjGx0HhlDZ+eEdnU0w1jIRTy
	 PxjjKbO+laPZ+WjlBu4gsdPcdgmc7fOdNksZC2M9jJes1ovTDLBGLT9YjmtlSZY0rcHpl
	 FupXHCU8yU/DQAb63pRrfnpvOEqvlTaHm7jV1evQivpYmneyiGKTNvAC765ORbcSbRN1I
	 YIP8xtWhgrigsbYmxPWUOtCyYGLKbsiSbVpWxhmkHlzMJKNEk2hLelIQFpuMVN5/sN6Eh
	 kwjscdO04ihf0KIgOysNZ1oBr/ueaEuGJIpUFpFq554/Nyq1+ezWrFRegffbnex/D8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445865;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bi8fw5mIkx00XcuXpPnGLQ6jlWgAytYUdyfvaWXsc4U=;
	b=sYNShzBm0CTiqXFx/LTAab92zuvW0gdLkMMnUPNawi2+ncl+E/dRAAb6cQypljh+JomR
	 /UfiGH9r8V4nO1xyP653MmVGVlz41Zeb3PdRv0uQp217TAu4xZMRMgNQjpkCfXeA62pZw
	 ymrn6mdP4gL+sYfJXWEozQ8747g7Uwa7K9JjdbAkCHE01WJcDLjXQEpn6u52rv9VXK9Nl
	 64FpdgaFs7y46h5CzbrP8/NZgn4WVu4v57URxYM6axv+cWmiyHSovleAe7G2ZjoDf8Kym
	 SpY3KqnYxjQ4kwLZs015DMnovv6gsS/LxwX462Frlg/pHnxtkIKpc7Ei9dxp98vbmZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f15cgY7+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B6E15606A33B;
	Wed, 16 Dec 2026 18:31:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f15cgY7+
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id ADA0A1F00936;
	Wed, 16 Dec 2026 18:31:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797445865;
	bh=bi8fw5mIkx00XcuXpPnGLQ6jlWgAytYUdyfvaWXsc4U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=f15cgY7+YrCAGwvS9V2vNNnuNPNip29+bjpSfbAQMkjoFsdg7l3vg/ob1KsTmzIhF
	 r4rv8R1ziwVDGU95PREhqyc1Bry6j47Pa46qUbviaNdZ25XwKTFFR7FX47i8oJT3Ft
	 PuUbEKPVkGY60ltVboS+5RZRbm37wi5kCzOWW4YIuXw6KBVreEXBbqXCjae58xTKlo
	 8amUcHKo7J52bXt+n8kA6xz0gJPa2aURHBgaj/fkgdN8ZyK+HntIcxaf8mdeKGq2KS
	 KRWhhKOJUBbt0JolDfi8EV/Yx7jq7Oieu2fNqylv/oNwbw6IJ6OpwcvXcjyGAeBY8l
	 QaFXX03ZRHVRg==
Date: Wed, 16 Dec 2026 20:31:01 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: linux-afs@lists.infradead.org, linux-cifs@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-nfs@vger.kernel.org,
	linux-s390@vger.kernel.org, linux-security-module@vger.kernel.org,
	netdev@vger.kernel.org, Alexander Gordeev <agordeev@linux.ibm.com>,
	Anna Schumaker <anna@kernel.org>,
	Benjamin Coddington <bcodding@hammerspace.com>,
	Bharath SM <bharathsm@microsoft.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Christoph Hellwig <hch@lst.de>, David Howells <dhowells@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Jakub Kicinski <kuba@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>, Jens Axboe <axboe@kernel.dk>,
	Jonathan Corbet <corbet@lwn.net>, Keith Busch <kbusch@kernel.org>,
	Marc Dionne <marc.dionne@auristor.com>,
	Marek =?iso-8859-1?Q?Beh=FAn?= <kabel@kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>, Paul Moore <paul@paul-moore.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Sagi Grimberg <sagi@grimberg.me>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Simon Horman <horms@kernel.org>, Sumit Garg <sumit.garg@kernel.org>,
	Sven Schnelle <svens@linux.ibm.com>, Tom Talpey <tom@talpey.com>,
	Trond Myklebust <trondmy@kernel.org>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Willem de Bruijn <willemb@google.com>
Subject: Re: [PATCH v8 00/14] KEYS: Drop key_type_dead
Message-ID: <ayLY5T6-leJFjD6x@kernel.org>
References: <20261212225653.4053928-1-jarkko@kernel.org>
 <ax3ZG8D_fQjmP_ui@kernel.org>
 <ax8M1BdQYIepnxeh@kernel.org>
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
In-Reply-To: <ax8M1BdQYIepnxeh@kernel.org>

On Sun, Dec 13, 2026 at 11:23:32PM +0200, Jarkko Sakkinen wrote:
> On Sun, Dec 13, 2026 at 01:30:35AM +0200, Jarkko Sakkinen wrote:
> > On Sun, Dec 13, 2026 at 12:56:38AM +0200, Jarkko Sakkinen wrote:
> > > When an LKM unregisters a key type, the garbage collector makes multiple
> > > passes over the serial tree for collecting live keys of that type, changes
> > > their type to key_type_dead and destroy the payloads.
> > > 
> > > Let  keys and keyring restrictions pin the module that provides their key
> > > type until the garbage collector releases them. This removes the need for
> > > key_type_dead and its multi-pass teardown. The user-visible change is that
> > > rmmod fails while keys or restrictions still pin to the module.
> > > 
> > > Subsystems caching their keys need to release them before module unload.
> > > For keys that can outlive their users, move the key type into a disjoint
> > > LKM so that the keys do not pin the client module. Reviews of the
> > > individual subsystem changes would be particularly helpful.
> > 
> > I went through Sashiko issues and they are mostly. I'll update this
> > probably couple of weeks from now.
> > 
> > No need for separate review better to fix those issues first. It's
> > important this is now rebased and they are visible (and totally
> > fixable).
> 
> I got the issues fixed I think. Surpsingly much had happened since last
> rebase and this caused many mishaps but there were also mistakes of my
> very own. I think I'll send an update after I have cross-checked the
> issues one more time.

Please ignore this version. I got all the post-rebase issues covered.

As part of TPMKey policy series I've developed an errata-driven test
suite for trusted keys. I think I go through this series and cherry-pick
the most relevant reviewer- and Sashiko-reported issues and use the same
test suite validate that the issues have been addressed.

This will greatly reduce the risk of this being an unsafe landing once
the patches reach the upstream.

I see this a bit more risky change than assoc_array drop and have been
thinking how to have some "QA guarantees", and this what I've ended up
with.

The suite already in the TPMKey series includes also LKM life-cycle
related tests, which I would add more for this series.

Br, Jarkko
