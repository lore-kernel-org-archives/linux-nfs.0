Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050772;
	b=LJnGCL0ogL9F7bZowyUwPAzMGAL1cgjg8XmqH5JOK0EZaBdzoWGGgIOHEeHLslJ8ZBeh
	 jwSX0kR08jM1ip2QQ9MleGx9Eo0x4djeyn9oo5ZmNsOw+yV4jHKtlklHqtST2LZy35Mkn
	 wGmGK9ZQm0p2UY5kUwTpUFf5+owrxIFt7i3G9uXOBCrpnjcqk+RysRnMwjYI7TGWzhqmx
	 JZM9gErToKeJnJW3jGaJ3lHQ+iweEkkRe2v9/ZG0+ObsRM9emFkCxx6xf0OrZELZ3kK8F
	 bXKtstSjvIsNK5q7Pgxv7ZnvLSUD+KqtGMHFd2xIeUw7PmBQFBoN+K2rbFcdgtNlVaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050772;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=B4LsK94S4/WbDkPu6QnUQu4n8APo5UUSJ1M1fetnzzk=;
	b=nPVAGJhPK3VikwtoGE6vf3itN0Sd0gUWsWiU20et5ubrCiB9V2TecpEVK70ntgCX+ObP
	 PBghszrV6deRGUbntFS1S9M5ITPcfXLtD67q16trfDoqN702NMQlaluCQhVCGaFoxY1B0
	 NuX7V+eATVZ/EFHVs4wbD7dV2TBvydfnK1sRTQ7AVPUXxhRMHCz8a2oeEhOjpScFuhDvs
	 l7+80zQi0Yq2qVeExFz8k3Ws3ufjmJrHKPKyC6jGInqElNafIT5Nu5dObdeHik7bFguqK
	 YWyMvjlBfxGYD2U+iUrOkpaj39Su5brhu5TY1TzF+UlGQ8bZ2RSf8VPpVagB4lxoqbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EvfGXnAJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 3B035606A31C;
	Mon, 30 Nov 2026 14:59:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EvfGXnAJ
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 3D0521F000C1;
	Mon, 30 Nov 2026 14:59:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796050771;
	bh=B4LsK94S4/WbDkPu6QnUQu4n8APo5UUSJ1M1fetnzzk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EvfGXnAJjosIyRKS89YFPV0pba7Ybe6peGvELZCp1iKKtRI9sIU/Sfwp/SaZDj9GY
	 S0Z9z1PChrZCgRp0gijVP1j0xoIYFd+RkNTjk5ApZW2Gl/MuWPsdHgVUcp8qVI8bEJ
	 LoHWJ0PGnjJHhps4NGqRAEcEyMQ+9KpLxLZzwlSAQaaEiPLkQ5bST6gu80mHfLN/bf
	 YAYLotGUbGfD4ZsF0KC2E1MdF6PUewWQNB8wksklJgnqG+pDxYi/sHdPk9ZGBja8fa
	 AM4oWNpL4ij6ujVB/uLDGyqcfKhjElJaFOv2rcrIJbdwTEhdXRINXMYh2G1RzOfJ07
	 X9h0Px58LX3OQ==
Date: Mon, 30 Nov 2026 16:59:28 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Marek =?iso-8859-1?Q?Beh=FAn?= <kabel@kernel.org>
Cc: keyrings@vger.kernel.org, linux-afs@lists.infradead.org,
	linux-cifs@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-nfs@vger.kernel.org, linux-s390@vger.kernel.org,
	linux-security-module@vger.kernel.org, netdev@vger.kernel.org,
	samba-technical@lists.samba.org,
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
Subject: Re: [PATCH v7 11/14] platform/cznic: turris-signing-key: Flush key
 GC on key release
Message-ID: <aw2PUKkUXIOc8EsR@kernel.org>
References: <20261129170543.2915157-1-jarkko@kernel.org>
 <20261129170543.2915157-12-jarkko@kernel.org>
 <aw1Ma5ClhwzpuGep@solitude>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <aw1Ma5ClhwzpuGep@solitude>

On Mon, Nov 30, 2026 at 11:14:16AM +0100, Marek Behún wrote:
> Acked-by: Marek Behún <kabel@kernel.org>

Thanks! I promise not to rush with this.

Br, Jarkko
