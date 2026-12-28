Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459822;
	b=XYL68va0EjwL7H9hMlbMbHYnxZuj4/qLJxNL65yfr60zfFltyFsU0rmL19pEuIlIaDmI
	 mj9Z47SVkTKJ2bEOP6AEVjcNtWgXCLHmlx35zZnPdlnLxMigCB9YmzZ/D+XnJu7hIm72G
	 YZSsdsA7w3OLg3Iik+o3uJWMfws5E9st22hbO+Vaft8PKF0Yw5jnNCTuviuaG8QgZndHG
	 JFIcv98d+XBdHqAc5q+2Lh9n5Eh4bAJ1w12c860rffikMQSMRquIMPEh+AXHbhZZSM7It
	 Buk9fxqk7GDgd7nMNTfYuNr6JYtfBEE86B/3BEd3c6f2E6kkMMYJ5KuI5Hj4GIluuaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459822;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=Z+dTUT6qsATbkkLtFCYnlK2YEm4+ZiNjc4xE34wnNidDBVeXR/XJpojPhs8xN6ta3VbJ
	 GcyVBrSWHbNQMuJKvDRTv18GZSsD5uln4XGmSPHeQPwT1e1Udh4JbBu2UfNN/HzYIX82k
	 B0otlkSZf6r9A9qE/G9uLNZqcxc6gLow0vZk9moGotimz3O9uYYJEZkikaghI04B8fozJ
	 b+C68DkuypPLKJ59IJjFsQW9Ha+gCO5A/gptNB+gwVhOubXpN/V8goO1VHgs16jfoRb8b
	 rb/ZqrC25wU8sVJit/XqdlYvjqqPf89e1psIhuSN150SG9TgnEgZnUzMRlFd+G1cU1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S3Sml0tK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4922606A31F;
	Mon, 28 Dec 2026 12:10:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S3Sml0tK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB43D1F000D9;
	Mon, 28 Dec 2026 12:10:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798459821;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S3Sml0tKpPMOMtacAjlgbiNwbyvWM9apa+6LyySrHs90eEFZt4KDcdaNXo/at0x1k
	 GeaaVzDkc/JOSbM+IGJeQIf9c4fL0KaVn0a4Xs+edVdLi44VEWbCwm5nU+lZWVYSkJ
	 42UzcLZ7fK6LA+DoIqkCZJu/XdeaAGqeVQc0ZCfgfwoeTrKQm1a5rGV6XmashRKXZL
	 iF7e0VF4a/UmCg5aAH65XDTyn1Ayp5aSFspUcUvSyTw5bMSogvf0pr6H4KMSoP++yc
	 iduip8+3GbM34jp4DTUngL/GskdiLnoCTqi8Jub21GGR72e3rPmvM4/2Gn/cCcjWH+
	 Aiv3EohI3qiQw==
From: netdev-bot+sinfo@kernel.org
To: Bin Luo <luob87709@gmail.com>
Cc: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>,
 Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>,
 NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>,
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>,
 linux-nfs@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] SUNRPC: serialize socket callbacks with sk_callback_lock
 in svcsock
Date: Mon, 28 Dec 2026 12:10:20 +0000
Message-ID: <179845982025.3287.16231633906161883042@kernel.org>
In-Reply-To: <179845953719.383.14510169410070925043.sunrpc-svcsock-callback-lock-v1@b4>
References: <179845953719.383.14510169410070925043.sunrpc-svcsock-callback-lock-v1@b4>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
