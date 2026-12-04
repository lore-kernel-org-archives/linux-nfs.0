Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394681;
	b=aoFNa6bXkASZKnWABZ+XP9Ih2anCEe/vL2c2Htjsc9ACplQ/87xMu28+YmQTXebaDMru
	 83jg66k5gKhfbAHUr4PkWBbTEmZLGeZLiGl0+j3wOWCJdjQU0pkUcy2ELyoVOzEw5I/31
	 gLdcplGquY8UVJ0t2CZPIxlGHA5J7XwitVVXoz/nY2fEIhzSVsAArilzhwoqBbjwkMnBQ
	 bWGjgjYkaj1MTu3IFCL3lAOJiThoVGp2I6xz6en/WH3F9uMixAxPbRTxMNYuW2pXgBPu6
	 NrMQlqrUjw7O2uaX9wpR94nDMuLzezhWvg7WCzm69qzqvre2Xj7DJbhL4QCTOku208Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394681;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=NSPL+1fbjHA6I4hfne+q5a3HmUxq1ziNor13jcb/nDc=;
	b=R9CpelKuAPU9kYZVq2x0VbY9oux/ki6DjsUHzpNUzPGuuKfKuPLeG/5SHpF/R8/fyqwu
	 VkDSWthHtKQuNaNdckbYqNYspDj1Wv2UgvKR2ameSnWcwQLYCcU/kV+mYQhSUfvM3IgDg
	 uf/XVXpuVJeegB0wRAuh3n30o7em72/ZoiWXS7IwN9AfjjY8WqQ/4fpL/J6roRXSDs5rK
	 9s4cfG1+L7pNa9tMwKlzcyWrwV9VhTx4Gdr2NwMA4pmpJbkCwhsknFIDkDdG6WVdKJGkV
	 MLl+EGs7jKOT4vzvoMHh32Qy0QfAUlUksvTzm0sN7/+6BFY0fr4aInRupUvR2wzukIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="i/WBT2Yq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FAFD606A332
	for <linux-nfs@vger.kernel.org>; Fri,  4 Dec 2026 14:31:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i/WBT2Yq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C60591F00933;
	Fri,  4 Dec 2026 14:31:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796394681;
	bh=NSPL+1fbjHA6I4hfne+q5a3HmUxq1ziNor13jcb/nDc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=i/WBT2Yq/It1o2fxsHIw63hyb5Sg510rM2SktsGdrVHF9WxNm2sP9d/JcbJJk51xk
	 baixIpsvt43xBnuV7nxYbtpRS3P2o4j33kiTvv0UltVr9y6/of83k19fNzuLjp5YsR
	 pIlA05VIcjhWuHxjnn4Hz66xrW1Kvs+StTYAnadWm4LD0Jb9CWtbwIJa7z76ae83BZ
	 mc63jha/pHIW15MvFaEzz2PGIQUUz1cywrS057la4qkHiGMdoV2mZcm+sBCSYhbHoH
	 Pj8YikxXr/Smbt06pr/We5g6svVQCKZXU2UxBOjyCI6/8UoJtT20gdgrkkjYrWO8h5
	 IlVEg7lq+ei7A==
From: Chuck Lever <cel@kernel.org>
Date: Fri, 04 Dec 2026 09:31:07 -0500
Subject: [PATCH 3/4] SUNRPC: Limit the size of a GSS reply checksum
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-gss-stale-reply-v1-3-902eae7812ca@kernel.org>
References: <20261204-gss-stale-reply-v1-0-902eae7812ca@kernel.org>
In-Reply-To: <20261204-gss-stale-reply-v1-0-902eae7812ca@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Jeff Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org, Chuck Lever <cel@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1224; i=cel@kernel.org;
 h=from:subject:message-id; bh=DcGnjytulMPptf5USu6pF3EWES4hkHRlC2TfSyjk3ec=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrEs61Ke5bsA7m01v186lPNVQlkF9koQuPaO8+i
 2T+4iE0zXuJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCaxLOtQAKCRAzarMzb2Z/
 lxy6D/4+RW+Uog5AlYqo0X1/yL+EUem8LWCoV1E5q0c1MYF0uVNjaa+GomFSw6PU53K7+pcGpXr
 MEQpf3yjKAosmqheeD+p9NsolyshH2KXrulZzpXtpSMaNCvBALZuvI2k0B30DhSt6BlPY2tUoue
 6Rij2eN5vRJi1aMVnVfYJdNKzIjNtVRkmQ9k8wgYcO3LcDIsnLx0S41LEBtA2RIJJi9AvsDhd6U
 tWwv5eMRv4CVljk5fYonQ44INjlEbbEsst3whgMnV13KAoW7/d3/iEqtfSYZfTOOLoMBM1oX53J
 74smQ4y3doBkYfR0B/WPd6Fov7MlxMsAHaWusK5zeVkrMHG0hTCUl2+YFCbkXM3BsILAiCKeHv1
 mbV73ploM95EVA+xUo3WOnskjwe9Q0XvKm7XQckgS06kE+JOtBO3U+bbeu/reCXpQLVHKAbiHYO
 3rTivKQ13IYC/4kxytvTirjK0ZW+v5W9qiN/gB8MMlVRGCZ+6gI7CIrC4LXf/g4lcc5kDELSMw4
 kWu8IObzMQz+8eJndK5S1lDDUAut804KoFnqqyfWUqYjkSanFBSxbhn6RTqZeatz3b9lmGWWOJ6
 +u66FmE8liu8SGFfwbzkj0Oy6NxAQvVB4u2TSemM6NqreECCNY8gfGm4I6vLPuw5q8YY9q5kUOX
 j28VivCtM1fAD9g==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

gss_unwrap_resp_integ() passes the length of the reply checksum to
kmalloc() before anything has verified the reply body. The only limit
is the space left in the receive buffer. On a large READ, a faulty
server, or anyone able to modify replies, can make the NFS client
attempt a contiguous allocation of nearly the size of the reply.

Reject a checksum longer than RPC_MAX_AUTH_SIZE, which is the limit
gss_validate() applies to the MIC in the reply verifier.

Fixes: 4047aa909c4a ("sunrpc: Fix gss_unwrap_resp_integ() again")
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 net/sunrpc/auth_gss/auth_gss.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/sunrpc/auth_gss/auth_gss.c b/net/sunrpc/auth_gss/auth_gss.c
index 56ed4dcd8e88..9b3f60464e7b 100644
--- a/net/sunrpc/auth_gss/auth_gss.c
+++ b/net/sunrpc/auth_gss/auth_gss.c
@@ -2027,6 +2027,8 @@ gss_unwrap_resp_integ(struct rpc_task *task, struct rpc_cred *cred,
 	if (xdr_decode_word(rcv_buf, offset, &len))
 		goto unwrap_failed;
 	offset += sizeof(__be32);
+	if (len > RPC_MAX_AUTH_SIZE)
+		goto unwrap_failed;
 	if (offset > rcv_buf->len || len > rcv_buf->len - offset)
 		goto unwrap_failed;
 	mic.len = len;

-- 
2.56.0

