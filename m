Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024093;
	b=T+C5NU16u2tmHNlINoi/AytPBIrM4gcKUJVFVzgBigwU5f4UgHZfkhtwpHLVnW/BEgjg
	 lIqPaeSOzgGdpnHPqINdA90a8jdaB/3ntY2WNWJ/jIE5O7xj3XLUxSNR7TEagwWSc1Iod
	 xgZM+zNatJcLnnyvpJKFXeWqz/1PY+QfTwIFgbhmqixShjJpKnD+HwRY3HxOI9cJf/4UP
	 8237mjU9KKyLZTvF89CG+TiZp9IidRkhYMnQSxL0XHdsoV4994eVUK5lteNrfkrO9SsKt
	 d0Crbbcqrc7ql52ZqUav/gXET8zvAvF3Kebr4JtFBHi8Tce6wPBi8ymIVBoT9ZdLO3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024093;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=SjA8qJwGhrd0lbVU6/BRfV/oi3aI89VKtaDdIarfxGM=;
	b=Mfa+4XLuenaBttlhWBNI/lAuwgVbLpG/sa9xj21tdxlujJxM3bGoAhQWmW643SBchklg
	 tFsRt8HIZDdl+7K3y+zoEqeUh2Vs6zvJNFfbBoDTWOSaI264BArbQuAhSuP/6G+ky9ubv
	 ZGdylMs/Zv0BmJvYv1DcOMKaei9cambst21MsfuhIQhM9IqEC7KBJEz7QeeyYOkCIbgSZ
	 VZ1ZId4RCOJ7RAyhs9IMkEkVb11wCyY6kAPLNd6GPW+2ftEMhzyFGGQEBxial94b2870n
	 vC7vkfyGK9GEPBfUuXQiu8cEwQTf86OVFIVfILCfO1PtN0lxXriC0Gofu01H4GLz+IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FOTrw6dP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3697606A31A;
	Fri, 11 Dec 2026 21:21:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FOTrw6dP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 346011F01562;
	Fri, 11 Dec 2026 21:21:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797024093;
	bh=SjA8qJwGhrd0lbVU6/BRfV/oi3aI89VKtaDdIarfxGM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FOTrw6dPPmMNtYS7MEvi7iFqPWwHFgO5abZ9x8a+9MurYyvb3r1qmm9GAQ/C4JwKs
	 dKQuY4AGhOJJdSXhKLmPju5Ub4PUjQotsw2GabZHzaqw2PYE2eJdMJcXAgi0jemeXi
	 kweVnvZ+nTD9GrYf54RT8a7zvVfv5PoyyEhfFXh0U0dzAZUW7kwtjMyLKX3OKYrJk3
	 nu7XXHK9caho9TZwY0NiW4JOAweWQQoXy3CSV1HMMaSSKFYp6lK8bG/0AYUABKofig
	 A5hrFhxppR5E6QTs/36eWzBPKfiDj+KZ+jYES+8NDM9ugvJxWrH/JtKng7f1bzXK0h
	 Gxdvi7TpO3rCg==
Date: Fri, 11 Dec 2026 22:21:27 +0100
From: Christian Brauner <brauner@kernel.org>
To: David Howells <dhowells@redhat.com>
Cc: Paulo Alcantara <pc@manguebit.org>, 
	Matthew Wilcox <willy@infradead.org>, Namjae Jeon <linkinjeon@kernel.org>, 
	Marc Dionne <marc.dionne@auristor.com>, Stefan Metzmacher <metze@samba.org>, 
	Eric Van Hensbergen <ericvh@kernel.org>, Dominique Martinet <asmadeus@codewreck.org>, 
	Ilya Dryomov <idryomov@gmail.com>, netfs@lists.linux.dev, linux-afs@lists.infradead.org, 
	linux-cifs@vger.kernel.org, linux-nfs@vger.kernel.org, ceph-devel@vger.kernel.org, 
	v9fs@lists.linux.dev, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>, 
	Christoph Hellwig <hch@infradead.org>
Subject: Re: [PATCH v19 14/17] netfs: Switch folioq to bvecq
Message-ID: <20261211-wiegt-achtung-westwind-15059122bc63@brauner>
References: <20261119083851.3306418-15-dhowells@redhat.com>
 <20261119083851.3306418-1-dhowells@redhat.com>
 <3331469.1795088978@dhowells-thinkpadp1gen8.rmtgb.csb>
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
In-Reply-To: <3331469.1795088978@dhowells-thinkpadp1gen8.rmtgb.csb>

On Thu, Nov 19, 2026 at 11:49:38AM +0000, David Howells wrote:
> If you apply this patch, can you apply the attached change to it to fix a
> potential NULL deref spotted by Sashiko[1]?

Done. Folded into the patch on vfs-7.5.netfs.
