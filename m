Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0A33606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:51:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kXpTKEH7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=hkHBcDBU
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7E61360B45;
	Wed, 23 Dec 2026 21:51:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LhcLuFNMl1-1; Wed, 23 Dec 2026 21:51:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 82BE460B4A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798062704;
	b=OVrwr0seE07Z+jhjT4hSLc9d3oGJKQoj8x0rCKIbbZom1RnGGFg/26cNxlSZ2t6cgO+K
	 yVVr0Q0oL/oIQO3G0OOj1RUENmI5Z5/hPtbhc+ySjTQAb3S/7otV587kUIlstTZxxQDxG
	 y32+9QUeZr2CgPhAZC9qAbg9UEA/N+Dp3rbWrK78RZDc/+Mo5ZxB7OS/AuCdNGniISuPM
	 neM+47sd18cD4DzArX6pfekKIQvZk2oqwIacM0ok6DQomb6QtTUr+9osUso9/eQU3Fogo
	 r3yPvlutqZUKuv3X2tNjDUzE6F8nuChtNCVFI9q9x1ktwz6Qbp/Sfzsa+TxhBMRfVdg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798062704;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=VX5wbwhJ8+UhwHRBKPBID8DX6L7By0YM5A6FuiGEAAI=;
	b=XFskFitvttWcI+xmXtbV2akbYHR/dPDuycThxPWZGLqRIQk5ktcYKLpoK7TOnjzhCGx1
	 Wr3Vr98PcNKaOBeGTlo75TM8gCsh+Tm9ekJmBrJxWYePp2A6d0rOEk44xBjDSl8D2gb+A
	 /o/JdFfEhE5UXutvA3JFZh+1rB6698HAsJzEGBCSg9sVt/Hqob7hhzdgnMeq35uDun3wc
	 LsuikKWqLfMCsGDLd+2ivg7QL3MWOWY/fJWroUYcfSNtH+A5iUHOW1SgKn9tK8gaMjOZh
	 hNRQZDYMMA54o1sxnMLFhoKmyj61AO2k9OsYgMfzsR5jNRlVrtX4jTCW1Q8njVNcL5g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798062704;
	bh=VX5wbwhJ8+UhwHRBKPBID8DX6L7By0YM5A6FuiGEAAI=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kXpTKEH70Q/pncs7bLDH5kqTJPxnrTKaslFBwHCCWHdfsUVpd3qaDyj8OMDf2jrOa
	 GgZt6nbqH7O/qMAzvtzxeJasLp05t4g24r88aBmEKbqQgFR5ylbnvwXWBoyh1yIHm1
	 8O7Q3nYs514Vy2bn3GudVpzwqUjMTgMvPMoZqYlJ/0BKQE3lpKFva8yX6b/7V0dTbi
	 trktLh3vv/U/gWhe1E9aeJrCsJAM07JdbAybymFSaR8rmQfB7E4w+9ZPV2k1hlnLHI
	 pbWBYSsewYuUtXdM8sVIJgmuRlpk+29ALlOdxEFzUwm3YxcGwndG+0RWrt8O9OgPYg
	 em3dg//FldmUA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 82BE460B4A;
	Wed, 23 Dec 2026 21:51:44 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A6FF41A6
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8D053808C4
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jGQC1SpyYKMu for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:51:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5AC1B808C1
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=hkHBcDBU
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5AC1B808C1
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:38 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gUFDxpesRkTaPgUFFxQkcG; Wed, 23 Dec 2026 22:51:38 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798062698; bh=DDUXn3GW+ruOsmua+XhYIaStJJ1fOb2OpQ+t2iQmrPI=;
 h=From:To:Subject:Date:MIME-Version;
 b=hkHBcDBU4WZeCFAR1qvbqWJzpGOwzrqYj6AVVBysmyOsG4DcNmz/lBR5ljjxUoXj5
 8SNKL8KWPq7WJzNj3RzlkPx6MC+2hiL9tCewGn1ZApEZ94R9fGXkU2qK1hyH1GI+zI
 582GEDv1Zxi5TA2DrCUZKG+3VcT5xN/PL/aZs6yFqyti+zU+UodS0zH3u1/kfVrD3U
 PQmNt/NbgpLaEzlezIzC4+3LtVaXqA8zVDRAZxlh7B5fp38VSynpG2x8SL9BJn8B7b
 XJ+JNuuSOlbMbckTtpaV+0merwksHKTfxzdWYxrceLeMNql0y8MRwf2xXAtxd3ZLBO
 iKl30mnCOu95Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 22:51:29 +0100
Message-ID: <287f57daa65a2f47b000d297c4d69d4ea28bdc96.1798062664.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <e788c9bb66cb5473ec05b0db0c500996a3f77f57.1798062664.git.giulio.benetti@benettiengineering.com>
References: <e788c9bb66cb5473ec05b0db0c500996a3f77f57.1798062664.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfI5KLr3LgOAtI7c/JJQPLE+YDXSgsb9UbQYRTim/ymPew1sdhaR8BvK4LHImkH+m646A7PpVHS24zo1t+OQSMcXpW7Uf6Yg1yFlW78UHp2ZJn3oEPOxM
 SkbIIMCBW57IeRzsiaD4kOa2JGSa+vcoa02+s7YTaVFzxNtCxL4TYwIaHkcUpjuWV4ICUe/2V6lDAs+V3/sx7kVgnfOGXmGCt9e/CdXMYnKDJIQ0pu+2YkD0
Subject: [Buildroot] [PATCH 05/10] package/tpm2-tss: fix FAPI build with
 glibc fortification
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The FAPI implementation defines its own vasprintf(), which conflicts
with the always_inline wrapper provided by glibc. This breaks the
build with -Ofast and _FORTIFY_SOURCE=3.

Give the helper a private name and make it static.

Fixes:
https://autobuild.buildroot.org/results/81f9a16698e1117530ae3ad77630a7f761216af8

Fixes: 89f3d90e24bb ("package/tpm2-tss: bump version to 3.0.1")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...eep-vasprintf-implementation-private.patch | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 package/tpm2-tss/0001-fapi-keep-vasprintf-implementation-private.patch

diff --git a/package/tpm2-tss/0001-fapi-keep-vasprintf-implementation-private.patch b/package/tpm2-tss/0001-fapi-keep-vasprintf-implementation-private.patch
new file mode 100644
index 0000000000..c758b7485e
--- /dev/null
+++ b/package/tpm2-tss/0001-fapi-keep-vasprintf-implementation-private.patch
@@ -0,0 +1,42 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Wed, 23 Dec 2026 22:13:07 +0100
+Subject: [PATCH] FAPI: keep the vasprintf implementation private
+
+The local vasprintf definition conflicts with the always_inline
+wrapper from glibc when building with _FORTIFY_SOURCE. Use a private
+name and internal linkage since only ifapi_asprintf calls it.
+
+Upstream: https://github.com/tpm2-software/tpm2-tss/pull/3230
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ src/tss2-fapi/ifapi_helpers.c | 6 +++---
+ 1 file changed, 3 insertions(+), 3 deletions(-)
+
+diff --git a/src/tss2-fapi/ifapi_helpers.c b/src/tss2-fapi/ifapi_helpers.c
+index 4d14c1d..d135cc7 100644
+--- a/src/tss2-fapi/ifapi_helpers.c
++++ b/src/tss2-fapi/ifapi_helpers.c
+@@ -555,8 +555,8 @@ ifapi_TPMT_PUBLIC_cmp(TPMT_PUBLIC *in1, TPMT_PUBLIC *in2) {
+  * @retval int The size of the string ff the printing was successful.
+  * @retval -1 if not enough memory can be allocated.
+  */
+-int
+-vasprintf(char **str, const char *fmt, va_list args) {
++static int
++ifapi_vasprintf(char **str, const char *fmt, va_list args) {
+     int     size = 0;
+     va_list tmpa;
+     char   *dmy = NULL;
+@@ -591,7 +591,7 @@ ifapi_asprintf(char **str, const char *fmt, ...) {
+     int     size = 0;
+     va_list args;
+     va_start(args, fmt);
+-    size = vasprintf(str, fmt, args);
++    size = ifapi_vasprintf(str, fmt, args);
+     va_end(args);
+     if (size == -1)
+         return TSS2_FAPI_RC_MEMORY;
+-- 
+2.47.3
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
