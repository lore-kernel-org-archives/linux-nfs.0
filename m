Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967317;
	b=zFKog3OP4IjWHoCPq/ynfJVRgpolGgnt0rZLe4P5TdBQq2Cxe7pnIYGrfUMSxOfxB6t9
	 1IzquXU/11nVmAitglOk0EQOs8hMseeawgYe7Z679JB4VTxlwerBi5MvDuUwhGoTt5sDo
	 C14KzzUA9G8yoLHGC4f4klmC1Pylcr/ennEmfLn2bGbwdV1PpPAXFoH9sY9ULCbUnuyTz
	 j5voB+1echLYZBsyt1rrUNHTscr/g8AWtusNkBTrHzJGHX0NFI7SZaxvAZOBTqy6B5Q5e
	 wA+ciWqosid4z/+dAoQTtO+R46ds2HjbybNza/EJ+Sy0+tyxu5Ioww+noUYZktWDzDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967317;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=P8yBOipFrMHiwOlnQHPrHyWJe6GzkWUmDBl/ilLivIk=;
	b=Xq6h/Ab4FeiGTwGofcU0ZUNKfLpzQyrXQTpjvuaM1rZbSYO8UqLFC2PQUEg9yC4FvvzG
	 0ix6b77EDiXd/WtO1iUPgR/71B8seIgLTQVR7e78Nd+B0X+XwxmklhkRRsOZfsjNF2TA9
	 4YiRIP2gCHAC3SZad0g6AB9rWCnS3awAoWEj823e3Upg60Au4ZyAZtKkWHVizp7h4uYFJ
	 wtDBz4CMc1T8lV4kjOFa5m8RNl+I9owl1QCdLk7cCZK1fQuN7yV+JkFesw4ro9RNqXnH1
	 5mX7AeckqDoZPcDmdQx5qTCQkkx6YLLWtIaNWEvc/MdQLSUpse2vSLw8yZfMB8QSSOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ondUC9yY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EC8B606A334
	for <linux-nfs@vger.kernel.org>; Tue, 22 Dec 2026 19:21:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ondUC9yY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DEDF1F000DA;
	Tue, 22 Dec 2026 19:21:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797967317;
	bh=P8yBOipFrMHiwOlnQHPrHyWJe6GzkWUmDBl/ilLivIk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ondUC9yYl4oj/K/6BJPUxAWhHdUSSjXGYDsLhvrTD4SGTW3a7ePZ/MXrZWtjyfwaB
	 5BMmhWX1SWjEn3IfuHnarddZgdjEWmlABTmo9XGSCdTt3TqZuYaVkdTg+12/yDh78t
	 L8A1CSIjYXByeWHkd+3vcy/vUFki//s0kf3FznaFxfFtArPnujEv/XM7Zh/DgYDIfT
	 cGVFXEK1omxTGrDAl4Cfr0cp2xud/NrXyMtNDe5hwFaxeTCRD8imGWNNwfWLV10tdD
	 /+owcmrPe0zFpwI7p1+OWKdv/RfV6VLRQskwUWnH2LTM2NFAwtwU0i6l4bH5nK/5wo
	 B3ZW9R1ZzLwbg==
From: Chuck Lever <cel@kernel.org>
To: linux-nfs@vger.kernel.org,
	shaos <shawnq1@163.com>
Cc: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>
Subject: Re: [PATCH v2] SUNRPC: avoid quadratic Kerberos RRC rotation
Date: Tue, 22 Dec 2026 14:21:52 -0500
Message-ID: <179796728222.696345.5285738112488037163.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222111443.216580-1-shawnq1@163.com>
References: <20261222111443.216580-1-shawnq1@163.com>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Tue, 22 Dec 2026 11:14:43 +0000, shaos wrote:
> gss_krb5_unwrap_v2() applies RRC before verifying the protected body. A
> large RRC repeatedly walks the XDR buffer in 32-byte increments. An
> on-path attacker who can modify the RRC field can therefore increase CPU
> work in the receiving NFS service before the altered token is rejected
> during integrity verification.
> 
> Rotate the data in one pass using temporary storage for the smaller side
> of the rotation. The temporary allocation is bounded by half of the
> rotated data, and an allocation failure rejects the token.
> 
> [...]

Applied to nfsd-testing, thanks!

[1/1] SUNRPC: avoid quadratic Kerberos RRC rotation
      commit: eff2527c79d4b233fb7b57dcd499dcf2945a3f1c

--
Chuck Lever <cel@kernel.org>
