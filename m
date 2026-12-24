Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798088651;
	b=G9NvZYqN5qrAdhaI7ac54F40G4KpPHaKYBxxSRv6NGcQB1+vrCVY6fIkrcPd/+86P0xf
	 eGREl2YFQvjAI5kN2LZF8zQZOnuQflI270WmZgwmfzX+IHWqhOdaN6famJ3oQd2MMDzDB
	 1clxda3nwaekkeqLHBKSh9uw5KkX/WgzGDGcbjXas46dmIV35JdCgTPm+9emslpnItIhw
	 GkxBkx1WlmcNG60sIF8tVIXvoqu8KC0FdXcdTUl3ABTZnYznKmcvs0ELlLMpeK/IhgL1k
	 MAgKV8h5Xgwz2PFExCc28S7M1afSzXIy+HFo0the3lD36MGcUUtfMEBM0sSxxY37xKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798088651;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OusrIpbF2aMSdg0E4aYFkHO1UaxrXw/GvpEVmRJfgG4=;
	b=EwiurEFEcfxZMvgVnyZ5Jo9uYD1nMb6YXaAa7tnizwRIHU1faGEEm7jlHmh7i++23Cfg
	 SXXaaWeQRN/kBdtP8LN87vUMMuh5nb99oyTjZ8K/4TgfTnKheeP4MuyhcWbghwlvTmnS2
	 I24Z613lOWWPD/mOwc0EU5x3pBPeLBu4QWZpFe6RmEWrTi/noSiAXE3ie/jjVy4OVp9yu
	 d0wkYcVtul6f1EDT5CzQOgA6IDawj5gCPvBT/LfYdmznvJPOlA350llyv9cnXqn+/4EyC
	 hYI9Gq6f+554d3xPCUYqx1IXq7vjYXpMHgOmnaFRFkguuKfShLMb6FHYEKgPeq5isPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=UKT81oSk;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 10143606A31F
	for <linux-nfs@vger.kernel.org>; Thu, 24 Dec 2026 05:04:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10143606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=UKT81oSk
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id A70BDC9358; Thu, 24 Dec 2026 14:04:08 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798088648;
	bh=UclpptrZ5Y4OJJmsY4/9mTGc/WTjrzkXNh6zDfpwv1U=;
	h=From:To:Cc:Subject:Date:From;
	b=UKT81oSkGkrZY0o57mJkNdlnZV23nksAGRjy3PXfap9BJRUlsYofG1wcOlftnHROB
	 qplIxKA3HS/dn455amm8M4ThGZpaeA8KuS/9VoSc0kGdDJHgH0+SDwGq+Fnsju+lHK
	 0bqwOV6eC3cNVy3cphyfAVVOUq/ppNEWUkjOtxBPFp+pKCfgbXTl+0NObZaeh/pehh
	 6q5FfJJjbTJlI76aOtjWfcBhZ1m4j6k5yTZ7BcZ/et0af27HYpIyS3ehQsOIrMQFE0
	 ezeGTSMCnK+12khwvE50HXBWEccglckBW81QafIgirZRDo0vqNJMUM+77gdvbClZiM
	 Y/hc0kB8u76Gg==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: trondmy@kernel.org,
	anna@kernel.org
Cc: linux-nfs@vger.kernel.org,
	zakinko@snowrabbit.org
Subject: [PATCH] NFSv4: do not cut a numeric owner down to 32 bits
Date: Thu, 24 Dec 2026 14:04:08 +0900
Message-ID: <20261224050408.8586-1-zakinko@snowrabbit.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

nfs_map_string_to_numeric() parses an owner or group that the server sent
as a number into an unsigned long and stores that in a __u32.  On a 64-bit
machine "4294967296" becomes 0, so a file whose owner cannot be a valid uid
shows up as root's.  The flexfiles layout driver decodes the uid and gid
for its data servers with the same function, and would use 0 there.

Parse into 32 bits, and treat a number that does not fit as an owner
without a local id.  Do not ask the idmapper about it, because nfsidmap
reads numbers too and cuts them down in the same way.  A string of 16 or
more characters still goes to the idmapper, as before; nfsidmap needs a fix
of its own for those.

Fixes: 5cf36cfdc8ca ("NFSv4: If the server sends us a numeric uid/gid then accept it")
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
I found this by reading the code, not with a real server.  nfsd cannot
send such an owner, so to test it I put a small proxy in between that
changes the number in the reply.  stat showed 0:0 before and
4294967294:4294967294 with the patch; ordinary ids and 4294967294 are
unchanged.  I have not run the flexfiles part.

The nfs-utils side is sent separately.

 fs/nfs/flexfilelayout/flexfilelayout.c |  2 +-
 fs/nfs/nfs4idmap.c                     | 19 +++++++++----------
 2 files changed, 10 insertions(+), 11 deletions(-)

diff --git a/fs/nfs/flexfilelayout/flexfilelayout.c b/fs/nfs/flexfilelayout/flexfilelayout.c
index 5c2897373..7d0e857d3 100644
--- a/fs/nfs/flexfilelayout/flexfilelayout.c
+++ b/fs/nfs/flexfilelayout/flexfilelayout.c
@@ -159,7 +159,7 @@ decode_name(struct xdr_stream *xdr, u32 *id)
 	if (unlikely(!p))
 		return -ENOBUFS;
 
-	if (!nfs_map_string_to_numeric((char *)p, len, id))
+	if (nfs_map_string_to_numeric((char *)p, len, id))
 		return -EINVAL;
 
 	return 0;
diff --git a/fs/nfs/nfs4idmap.c b/fs/nfs/nfs4idmap.c
index bc397110d..79c254a8e 100644
--- a/fs/nfs/nfs4idmap.c
+++ b/fs/nfs/nfs4idmap.c
@@ -162,19 +162,16 @@ void nfs_fattr_map_and_free_names(struct nfs_server *server, struct nfs_fattr *f
 		nfs_fattr_free_group_name(fattr);
 }
 
+/* Returns -EINVAL if @name is not a number, -ERANGE if it is too large. */
 int nfs_map_string_to_numeric(const char *name, size_t namelen, __u32 *res)
 {
-	unsigned long val;
 	char buf[16];
 
 	if (memchr(name, '@', namelen) != NULL || namelen >= sizeof(buf))
-		return 0;
+		return -EINVAL;
 	memcpy(buf, name, namelen);
 	buf[namelen] = '\0';
-	if (kstrtoul(buf, 0, &val) != 0)
-		return 0;
-	*res = val;
-	return 1;
+	return kstrtou32(buf, 0, res);
 }
 EXPORT_SYMBOL_GPL(nfs_map_string_to_numeric);
 
@@ -733,9 +730,10 @@ int nfs_map_name_to_uid(const struct nfs_server *server, const char *name, size_
 {
 	struct idmap *idmap = server->nfs_client->cl_idmap;
 	__u32 id = -1;
-	int ret = 0;
+	int ret;
 
-	if (!nfs_map_string_to_numeric(name, namelen, &id))
+	ret = nfs_map_string_to_numeric(name, namelen, &id);
+	if (ret == -EINVAL)
 		ret = nfs_idmap_lookup_id(name, namelen, "uid", &id, idmap);
 	if (ret == 0) {
 		*uid = make_kuid(idmap_userns(idmap), id);
@@ -750,9 +748,10 @@ int nfs_map_group_to_gid(const struct nfs_server *server, const char *name, size
 {
 	struct idmap *idmap = server->nfs_client->cl_idmap;
 	__u32 id = -1;
-	int ret = 0;
+	int ret;
 
-	if (!nfs_map_string_to_numeric(name, namelen, &id))
+	ret = nfs_map_string_to_numeric(name, namelen, &id);
+	if (ret == -EINVAL)
 		ret = nfs_idmap_lookup_id(name, namelen, "gid", &id, idmap);
 	if (ret == 0) {
 		*gid = make_kgid(idmap_userns(idmap), id);
-- 
2.54.0 (Apple Git-157)

