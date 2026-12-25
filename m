Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798158533;
	b=uuEq9KN+E0skNbd4FpdngfISC17PPjYp/D8ZygA//KzuSQo2R6TV766Cie4TQrv1ZoQp
	 qfeklCVbhRLOyYqRAN2aGlUjRO+TKF+DSfhV0U6tD3BDX9WhctSRZe2nAz6K0fiQZOCJx
	 WPuSnwxRA3KJiMYmbTM1yP6Z5TWkATw2f5AJjRFUgsIz1Ow61fYqug0PEb94yR5B/TK9y
	 oXriL2M1bAlscXxiN6f04E13FtPn39xYiCg9IarEEuf+mqIalAD+pdxLRC8WT3XGZv5K4
	 bXIAQ72VW5qvo3QSrRr5eB3XajQNdbhtcKknzfwJmZKr3U5HtQjNgG3hu++zLr3QWUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798158533;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=kZ6DsNV0u1jybZTDGfkYQ+zAFAZKFUWzt4kGTg2jKlU=;
	b=sQHT7lMFDAmz3iciVU/n5afQHRNXLmqm+fn5na8IXh85jJVFImUeR0dVON/XbXBfkrhm
	 4lnNz9lTyB8EhagHACCb0mO2yGF5oETydJ3Mmp9eUSGkQuMiXjcJ0kCAhtFQShthpO6la
	 mOOH0WQBHA8v3sE99PQQUhNYXlpEDZVUpadC1zXsFFxLBH5FSBsxKc9DshGexDMRAfgP8
	 yuvaVYGTu4St2sLHWI3Hzquj93JKoqbqe6T8x2AffuiAQZgfMK2OLH7A518nyDEODNgvH
	 pQn1dun/OKuPbc2dlVK3l5AKdXkEsk9CIQ+qKviWSI6pxJYNKl0UmcrxZHSA2UbPdRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=krPR9XPE;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 29639606A31A
	for <linux-nfs@vger.kernel.org>; Fri, 25 Dec 2026 00:28:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29639606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=krPR9XPE
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 833EFC9358; Fri, 25 Dec 2026 09:28:50 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798158530;
	bh=UzglOeAoLmG8/UtJApQhFGqAFJcTpYyemQURb9fhEj0=;
	h=From:To:Cc:Subject:Date:From;
	b=krPR9XPEWj9meIPyEv76NkjYv6BNb4tBp37bWblX+oH0ARprTiEzpWNfTcqhBDsMe
	 hEiFBEiK61qnDY/0E4YEu9WKr/xIIrL3LOCCrJndIB2CoWZYAOR5Fz+pVd9MK64ryl
	 dle0g8qlsYaXfPvWhvrbOyyPTpSBAbYoQedZTwtuCfSggo69/yqjPAC9ZzrkY8VCqe
	 mdd5/ocwizGRnymvtoqIYKU57tsM/dCDbsLZ2oIxz6Wuq+rPzQMNmN8+T6NihBUcuU
	 EaX+f9TAMeNJuk+771ub3nsAlZ0av2EdmyOAZd1gfY1xah4/gaT1LZdtqOYgznzbcu
	 yX6PsDkIqLq7Q==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: trondmy@kernel.org,
	anna@kernel.org
Cc: linux-nfs@vger.kernel.org,
	zakinko@snowrabbit.org
Subject: [PATCH v2] NFSv4: do not cut a numeric owner down to 32 bits
Date: Fri, 25 Dec 2026 09:28:50 +0900
Message-ID: <20261225002850.26303-1-zakinko@snowrabbit.org>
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

It also takes only strings of up to 15 characters, and reads one with a
leading zero as octal.  What it does not take goes to nfsidmap, which reads
numbers too and cuts them down in the same way, so "04294967296" is root as
well.

Read all the digits as a decimal number.  RFC 8881 section 5.9 has no
leading zeros there, but nfsd and nfsidmap accept them, as decimal too.
Treat a number that does not fit, or is negative, as an owner without a
local id, and do not ask the idmapper about it.

Fixes: 5cf36cfdc8ca ("NFSv4: If the server sends us a numeric uid/gid then accept it")
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
Changes since v1:
 - read numbers of any length, as decimal, and refuse negative ones here
   too; sashiko pointed out that these still went to nfsidmap
 - run the flexfiles part

v1: https://lore.kernel.org/all/20261224050408.8586-1-zakinko@snowrabbit.org/

nfsd cannot send such owners, so I put a small proxy in between that
changes the string in the reply.  stat showed 4294967296, 04294967296,
-4294967296 and 0000004294967296 as root's before, and 01000 as 512.  With
the patch the first four are 4294967294 and the last is 1000.  Ordinary
ids are unchanged.

With 4294967296 in a flexfiles layout, the client used to write through
the data server.  Now it refuses the layout and writes through the MDS.

A string that only starts with digits, like "4294967296@x", still goes to
nfsidmap.  The nfs-utils patch that I sent on the same day as v1 covers
that one.

 fs/nfs/flexfilelayout/flexfilelayout.c |  2 +-
 fs/nfs/nfs4idmap.c                     | 40 +++++++++++++++++---------
 2 files changed, 28 insertions(+), 14 deletions(-)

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
index bc397110d..c2c00647d 100644
--- a/fs/nfs/nfs4idmap.c
+++ b/fs/nfs/nfs4idmap.c
@@ -33,6 +33,7 @@
  *  NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS
  *  SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
  */
+#include <linux/ctype.h>
 #include <linux/types.h>
 #include <linux/parser.h>
 #include <linux/fs.h>
@@ -162,19 +163,30 @@ void nfs_fattr_map_and_free_names(struct nfs_server *server, struct nfs_fattr *f
 		nfs_fattr_free_group_name(fattr);
 }
 
+/*
+ * A numeric owner is decimal (RFC 8881 5.9); accept leading zeros as well.
+ * Returns -EINVAL if @name is not a number, and -ERANGE if it is one that
+ * is not a 32-bit id.
+ */
 int nfs_map_string_to_numeric(const char *name, size_t namelen, __u32 *res)
 {
-	unsigned long val;
-	char buf[16];
+	bool negative = namelen > 1 && name[0] == '-';
+	size_t i = negative ? 1 : 0;
+	u64 val = 0;
 
-	if (memchr(name, '@', namelen) != NULL || namelen >= sizeof(buf))
-		return 0;
-	memcpy(buf, name, namelen);
-	buf[namelen] = '\0';
-	if (kstrtoul(buf, 0, &val) != 0)
-		return 0;
+	if (!namelen)
+		return -EINVAL;
+	for (; i < namelen; i++) {
+		if (!isdigit(name[i]))
+			return -EINVAL;
+		/* Once it is too large, more digits do not matter. */
+		if (val <= U32_MAX)
+			val = val * 10 + (name[i] - '0');
+	}
+	if (negative || val > U32_MAX)
+		return -ERANGE;
 	*res = val;
-	return 1;
+	return 0;
 }
 EXPORT_SYMBOL_GPL(nfs_map_string_to_numeric);
 
@@ -733,9 +745,10 @@ int nfs_map_name_to_uid(const struct nfs_server *server, const char *name, size_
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
@@ -750,9 +763,10 @@ int nfs_map_group_to_gid(const struct nfs_server *server, const char *name, size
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

