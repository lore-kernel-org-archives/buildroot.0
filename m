Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0E65606A31A
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 18:50:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LeRJN13E;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=l8wDqpkB
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BC33260FF0;
	Wed,  9 Dec 2026 18:50:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gw4KyMXwRAGh; Wed,  9 Dec 2026 18:50:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B296460B1A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796842249;
	b=R4MEhpRIAYz1GDTn1QC4+cl+CItjuJ4H3boQqSoUzoQctUSIg7gdFKfALT0CrzVTb6o4
	 4Cr8snx5gXhWUNYFhX7NBwgpoYOBSDQ8SnTImbhtzyA5dn8WGrHHkkMcyb6BN1L9/UGMP
	 CeBLMXpvRXCr9k04XoyoDZV7CXV1HFt48Wr+uoBlHY7n5ZbZ2JVeHO1DGC5J20zym9vQV
	 fEc7i3+b+jMRbPwd+SXCrxmFSXiJxf+rOuWTD9tasP6nTI4SH10ZoHquSTz8LLSHJkEQR
	 c3spmnw9p97z1KYzVMI/XMLJjKVumE1heS90++w7R6u4ShxXRwaCZE1VfiCpV5J3cPg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796842249;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=eDCJq6s8cVSOw+OOEUnKGCzCe05wED3Wm9NLkL49Rqo=;
	b=qpDZr/tNPYuQOqb28YesO7i4aIrg7irxLAlbNMRYk/R1hcosJqafDKZbRMqjQPOKgkXU
	 s7KUV0yfZmVJOhVDjTsEoPrJ5U9JSqDCI4IFmHnYgqu/wap0kd5ZUbuSgvHBfkmwnoxsx
	 ktaSXSzv6CFuac73f014TsW+A2sNL8JVzsH0wwglH90CS0ttdVWu2ew7TPceM+JC+btpb
	 nH3GFsDP/hdaK0jUH6GxPPA2Eny9/4q7eBeqMBO7BGtWDpdCq0SBPakM7lpg2IyDf6zyh
	 xRASlFpRTsdJXBrmh5DUyhnTaT4FxIh3blRpE13yHEvb6D87GcVBErvzIcHHxCix+mQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796842249;
	bh=eDCJq6s8cVSOw+OOEUnKGCzCe05wED3Wm9NLkL49Rqo=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=LeRJN13ETXP8Id+3xY3FvVI8l4USysnkihsl/jJ7TuNsPgYkaQkvV4gYIYFRFDGzT
	 taSzzQjc6bNwaXHd+h3MBAC69c60DyEh86XuL8cWyLCQI3ZOvPRJg/ZzJlpl9X0qEC
	 pVy/Nh1xXO/Ny23tvM3JPR2+YcBtv4Kpi1bxw8A7pFkgD3G/Ykh6ihkYB5Sccic7Ky
	 fY83Vq88FYuVhAvdb7ocUf/cERbnLXSg0pKI3U1xm/txKmLuSWbmVzW4Bzdc1lRhTv
	 /n25oqrRH7/4iowY979X6CKiD7MNaIpzCR+1U2/guFDpwOeY2YiUfOXqsLa++1SXPB
	 Tiq4hRRjmI5rg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B296460B1A;
	Wed,  9 Dec 2026 18:50:49 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2AB421BF
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:50:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1C4C585115
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:50:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Zg1orWuY97o0 for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 18:50:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 01C1884FF4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=l8wDqpkB
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 01C1884FF4
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:50:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796842229;
 bh=LO5/4kB2zG5O2xhQPC8mJu8s/C1ZzHU45EQE9pmF8T0=;
 h=From:To:Subject:Date:From;
 b=l8wDqpkBx1qAn6xMq7ovdXi90HzGllhOUPspoC/hihZ9vHOoTmwX6pkw+pXr8ehL4
 29/emvxPpHhM7MiQ++BRM8PY50wlJzqZuTfDt/0WcsJnkSErgClTwKiTbqxGdb0LTH
 eWIGmT7bHoSt7AOAgZVArgNWY/GXaL7/XaTqtBwt6IP2DvgniV4S9f1/dlM5IlgPsZ
 baUiAY7hkVAOUL/vXB7OxZSfKCY4P/RbSTr7r54j4/m1SZQG0KpePSBjqxkQqLouwu
 FmICbvPZz2jKKU9FC4hViSU7hMfPLa/iQNztia1NGF1OSIGWDgbubwEHXLylPaSswt
 oLh+AB6TQ5c3g==
X-KAS-Sym: v3:f51bdf72230551df:V0JIqkVJ96TJfMgWcdIIPQqVhCGwlW1a37mamp1fOKg6+
 aiKiofCjferylwztJjIVLTCtwE4icLqeIc29aHUekiP3gtAkLTQgaxKCdoPr2or6Cw9nHQRg5AF
 LEmL2NUQQmLeYRBsxeGPJ9+/tsBwb8udJONNOan48PTDffXu6lMuSAikjYLd8th3H+Ua+1Ua1TJ
 XrVkGGiTxXbx1sXVDm3Iv6BPrKo6vr+goa2tMLk/i7LwTPlmPMsI3ICRG4deS8lSgRDufaVytUd
 lUsiGSmt+DPv1V1CJGi6Qd9zPytU9G211n4hj0h5REp0dYYfb7Ru0vjYPcQQEsSuqix5K8Qw==:
 fhYLLe2ziYAfuAM+Kdn8wyJX5VkINcsVyrnIXS7CWRDPnW8o2VTJWrjtmGqyVLoaAT9PKlFRXGz
 pAMeDVPSiV/3FEJndaL4wiXbECMOx4LJ27P7SNPwaLEsuauigg4i+skUovjp/SR0Wt68TOJ8jkF
 M8gGhPSACOyr5D1OdxMvfrOHCkE2z7QmnZ+BpGC/CoQQklcNKN/cu3mppp5KD967MSU3fQcaAQC
 /XEqgF6Z8BwBVZA5BKgLyVttui983TTTwZ2vLBDkn5x+peLpiSODyU1ZThOL5cKGK18j2Ejn9S9
 tOA4xvs5zt8KxV1rYAOcMguf98LmansbVYN845zwZAe4erU5oo65XTiuY4iiaXwAzddelmawZYQ
 Ld4TiI2UnYzza5SgjGd5vaa0AbMxGKv6Wht9AzFjgyYhf1er9jNHsbXfiM7XARxcCMKuylY4RFh
 DMuuebIEqayuyvbiwsztk8e5i4w58UbIyni0WCokLPNFPI9LjNx+I7rcc01lKxQRFBE4jdIbaac
 RtNdDkxeec4yEgTb4jzAV0mFTRVYJFFAcLEwjs6Eo/McFpPCSRtyp8/UuBhDwJXEBZT8GlCszp0
 nYpHTw==
Received: from fli4l.lan.fli4l (p5b3a0ee0.dip0.t-ipconnect.de [91.58.14.224])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id DF94AA4C3BF7
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 19:50:28 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:51380)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xbMkG-000000007tn-32aH
 for buildroot@buildroot.org; Wed, 09 Dec 2026 19:50:28 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Wed,  9 Dec 2026 19:50:28 +0100
Message-ID: <20261209185028.3937852-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: --
Subject: [Buildroot] [PATCH 1/1] package/spandsp: bump version to 3.1.2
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
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://github.com/freeswitch/spandsp/releases/tag/v3.1.2
https://github.com/freeswitch/spandsp/compare/v3.1.1...v3.1.2

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Gitlab pipelines passed:
https://gitlab.com/bkuhls/buildroot/-/commits/6663416a76f025a86f04c6f5219b0e5ed08ecc36

with the exception of unrelated build errors for targets:

bootlin-x86-64-glibc/build/asterisk-24.0.0/.stamp_built
https://gitlab.com/bkuhls/buildroot/-/jobs/18788285849

menuselect/menuselect: error while loading shared libraries:
 libxml2.so.16: cannot open shared object file: No such file or
 directory

bootlin-aarch64-glibc-old/build/freeswitch-1.11.4/.stamp_built
https://gitlab.com/bkuhls/buildroot/-/jobs/18788285834

./.libs/libfreeswitch.so: undefined reference to `getentropy'

No new build errors are introduced by this bump.

 package/spandsp/spandsp.hash | 2 +-
 package/spandsp/spandsp.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/spandsp/spandsp.hash b/package/spandsp/spandsp.hash
index 7993d5e243..f73c270f6c 100644
--- a/package/spandsp/spandsp.hash
+++ b/package/spandsp/spandsp.hash
@@ -1,3 +1,3 @@
 # sha256 locally computed
-sha256  71b3f1492cd5ca3dacdaa7eb6b54f5d14e0e2267ae0a1df09a87ca93cfeb1401  spandsp-3.1.1.tar.gz
+sha256  644668f459dde4ac5de8e8652fc557b7a50a256fdb7993fa689e9ed8ae64d49e  spandsp-3.1.2.tar.gz
 sha256  366576cb0b869cd9e95a4882878607314650488ac635e5df0692180382e9666a  COPYING
diff --git a/package/spandsp/spandsp.mk b/package/spandsp/spandsp.mk
index 0ae803a31f..f54063efe4 100644
--- a/package/spandsp/spandsp.mk
+++ b/package/spandsp/spandsp.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-SPANDSP_VERSION = 3.1.1
+SPANDSP_VERSION = 3.1.2
 SPANDSP_SITE = $(call github,freeswitch,spandsp,v$(SPANDSP_VERSION))
 SPANDSP_LICENSE = LGPL-2.1 (library), GPL-2.0 (test suite)
 SPANDSP_LICENSE_FILES = COPYING
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
