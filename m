Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980542;
	b=Ah5SdqdxOqLAimTECACcwISG75LNfLuXXy8BkidtwMwgft3mESPWv6oDPmMvRJaBM7Vg
	 7rvyOmOl3eUGvkGRcSw9aZof2IcnUIuGAnUdLGovQJRPwNyowoX5SpFWrAx+QQSUm9+Pj
	 9346c45gd1UxPg5prU3I7iFxGsgYQVWqwW0b8cdkorHXL7FrIDKM7pmsNpmj/8yl5jOMI
	 RkV+8P4Vu3mpIdbRex2RemJVz9QdjExHTfa9Np0IMxWArGsjn4S3di8VVmFFq8FHr3VOI
	 RPuX9HSSWEAGsPgHMM9yM8dTCMV5gOYgndbu9hf3Wr02wztL1a2fFA+wQCpLVjGQQRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980542;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cjTOcewbbt4Fak+JCnar+Y4vigEVogcjE8t0TI4qNVo=;
	b=LCLyWleVDyjSox2OB1p9NfyxZ8TvM0wTrp3kpgwyEdwGP6hz4ZD5AAo2ErYztf+gc5iG
	 JNCGG8VehHXTlww2qJPBwpvs92dZmEc2uA58zQm+BFBbxuF+YNiBsbVV/MwWzbNYwh6rW
	 EAmLKq6ta8kaGCDwywMPwyu+QJ9VATc04SzEkyppwm+SVtZBizSnJMhTOixglgCCIfmtz
	 GeWPyyDkWUSKFYCIP2tmybt0dUYdIhND7PLDCJv4rldhwIh1OVCA25gtenshVILZIALiJ
	 05pznltqXbn+5a+6vDh2LZJ/kl8i9GTXy47DNx+sVxnCBQTkhohKPKIWN8vxwkAvLPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XMUeMg2V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id AEE51606A325;
	Sun, 29 Nov 2026 19:29:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XMUeMg2V
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 418881F000C1;
	Sun, 29 Nov 2026 19:29:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795980542;
	bh=cjTOcewbbt4Fak+JCnar+Y4vigEVogcjE8t0TI4qNVo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XMUeMg2V71boqfUaPku6ekKRc51R/iykjLkg6rkeo4QPR4lkt8FID6PC+f56z8JOd
	 AoW/0y/2VCNpRmk/nTnhoXMIbts2pQM112Be6KctAqSXRXt5079PMD/+DrRftjw/Xq
	 ckebLXJNIKAcrs4urE0qkBU96uw8ihh7o6JudJoxn3fZpwoVycOuuhwE2wdi0fVCxn
	 F2lPlp37RcwxphkP9deS+u/RSjM1AegSnljpxG2fT5pofosM0Tm9KeVIQYn2ZPPBDI
	 rY+VUQHwfLrAEB408y1NvHpWKd2iFMPewChjxw/W9epfOYqkf2nMcEmREgRqiy1p6d
	 5PRSPe/vrG4zQ==
Date: Sun, 29 Nov 2026 21:28:58 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: linux-afs@lists.infradead.org, linux-cifs@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-nfs@vger.kernel.org,
	linux-s390@vger.kernel.org, linux-security-module@vger.kernel.org,
	netdev@vger.kernel.org, samba-technical@lists.samba.org,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Anna Schumaker <anna@kernel.org>,
	Bharath SM <bharathsm@microsoft.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	David Howells <dhowells@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Jakub Kicinski <kuba@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>, Jonathan Corbet <corbet@lwn.net>,
	Marc Dionne <marc.dionne@auristor.com>,
	Marek =?iso-8859-1?Q?Beh=FAn?= <kabel@kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>, Paul Moore <paul@paul-moore.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Simon Horman <horms@kernel.org>, Sumit Garg <sumit.garg@kernel.org>,
	Sven Schnelle <svens@linux.ibm.com>, Tom Talpey <tom@talpey.com>,
	Trond Myklebust <trondmy@kernel.org>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Willem de Bruijn <willemb@google.com>
Subject: Re: [PATCH v7 00/14] KEYS: Drop key_type_dead
Message-ID: <awx8-p5_ylfbt2Gd@kernel.org>
References: <20261129170543.2915157-1-jarkko@kernel.org>
 <awxcqd5pArbBbCs9@kernel.org>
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
In-Reply-To: <awxcqd5pArbBbCs9@kernel.org>

On Sun, Nov 29, 2026 at 07:11:09PM +0200, Jarkko Sakkinen wrote:
> On Sun, Nov 29, 2026 at 07:05:29PM +0200, Jarkko Sakkinen wrote:
> > This installation of the series is mainly published due the improved
> > draining code that filters according to the key type. Teardown is further
> > softened by a dedicated fail-tolerant WQ and chunked reading.  There is no
> > rush to merge this but getting the influenced subsystems to review their
> > part would be important and valuable so that we can start planning
> > scheduling with likely earliest ETA of v7.6.
> 
> v7.5 lands rhashtable migration (from assoc_array). For neither there
> is a perfect timing to land them as they do a "from old to new
> world" change but by staging these "vector fixes" the whole process
> is manageable. Nothing that unusual or unforeseen.

Although getting patches up to chunk based processing would make sense
already for v7.5, if that is possible (with a relaxed tone, would be
nice that's all).

That would simplify the changes for key_type_dead removal i.e., this
patch set, and we would get part of the code that needs to work properly
into production sooner.

Br, Jarkko
