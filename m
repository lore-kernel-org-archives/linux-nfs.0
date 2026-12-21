Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797813152;
	b=5R40ZO53jPiJ9PCvGkHpc3l0TTvqSb7Ap360F9GOYtsuBR8jGG7gi83WHX8Nznd/ad0p
	 fqefo/sx+mOdrxmxuI1FR+cYSFZofZXnJ2rTIUloTRuwGiaLUL3pLbSm52KxqaOD05HgD
	 7WsnEekJkp60ckXhdQM+RY+J4m0J34hDC8Qj4W5vH/QmkK0DYrK0vpzLPWykVvn5dqWVW
	 ncGHZeTHpLtYbPe3JbQymwJOf8WvFglGBySN0tfqq/ehcyxmKlDUoKvCrdxhDN7FbcJ/a
	 B7Wy/ve/w+TYy4ydrtKC2YTcXisNGIJ96VPFjrKh585aU33uiEgqTfdMGTXUZW2CBCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813152;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QYwlPrmHfcngV2RCursxEu3Ewyz5Tx1xwnqmAay9WMI=;
	b=E41nrdY0Tyo/d6Sa/8lN1EQhFW2kXpmKQZGiIk5SSEkc/bWzTPxxOO8i0ioIBBbO/wma
	 pLegNUZYPebZC+VBQv6SFDaxtOyb5Es4Tbu8VhRERsfhVibZBjDyi9u5VI9mbRDFBZBjc
	 BAfIhxqDYpQBqa/P/NR5tfKpgjTIPXhPl+Nm0ZjC+uut026p+NW38YfrZtpqR0sY2Fc9x
	 aQtoDTkIp6cJiiCKRjVXn1PSUA36jSZ+1x14Jmi4sl/zlphbIjjda6XeGhsXbFMHfKAkx
	 rWyuWotk24TTiImqOg00d6BCToRCjHdPDzbwQBnwgVPA+fAdr5aXwo8iaZBGkkS90xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GReT6Bph;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 9B9D1606A332;
	Mon, 21 Dec 2026 00:32:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GReT6Bph
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 6764C1F000D9;
	Mon, 21 Dec 2026 00:32:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797813152;
	bh=QYwlPrmHfcngV2RCursxEu3Ewyz5Tx1xwnqmAay9WMI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GReT6Bphja0V8Y8faAO8+M+FU03mF0owv31ZsVqqsKV2/ZGk76nAt7h1q0miOx0Bq
	 UuVVjIVQapVyncfeO1DObIX0oRm6f6WV/63cGA95Yeh0ECcrkDNT2jw+Tj/qAqcL9B
	 goC6LvCicgA/UgKi5aMtPCySfNP3yNTyOcJ1YI7/cQxfLNnwIX5Vjgu6gy/JVeqGjU
	 9czNVjjR5iMH6+T13tC25eaRUvUR00CHeRJkrjP0rF+A7YWT9vs4n1FoVL69G16I9q
	 gHYQmpjMStDo+XhyZS2hSGhVzbScrmX2n67yLK5BjECM2luIijLCcRQ4ZrX3Z+/3ll
	 KBxlU/qSJJKVw==
Date: Mon, 21 Dec 2026 02:32:28 +0200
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
Subject: Re: [PATCH v10 00/15] KEYS: Drop key_type_dead
Message-ID: <ayhznOESc00XmUlS@kernel.org>
References: <20261221000657.335245-1-jarkko@kernel.org>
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
In-Reply-To: <20261221000657.335245-1-jarkko@kernel.org>

On Mon, Dec 21, 2026 at 02:06:42AM +0200, Jarkko Sakkinen wrote:
> When a module unregisters a key type, the garbage collector makes several
> passes over the serial tree to find live keys of that type, change their
> type to key_type_dead and destroy their payloads.
> 
> Let keys and keyring restrictions pin the module that provides their key
> type. This prevents module unload while the type is in use and removes
> the need for key_type_dead.
> 
> Release cached keys before module unload. Where keys can outlive their
> users, move the key type into a separate module so that the keys do not
> pin the client module.

OK, it's at least better than week ago. Good enough to continue next
year so spamming stops here for the time being. 

Br, Jarkko
