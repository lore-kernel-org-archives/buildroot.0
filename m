Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6450E606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 18:40:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=lDUab38O;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=FtUk1CTi
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3D0844066C;
	Sun, 13 Dec 2026 18:40:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aaWte3SMutB7; Sun, 13 Dec 2026 18:40:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BC0E940684
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797187253;
	b=nd1KZVHWjQtugzcmQ5CUIQIB2zUaEoA20RpjHgMKRS2EzRLDxBPgIjlBO/DvVR52jeBW
	 riDzpdxrh/Ps5FCSzgR+YZ/TKRAb9pEsQlXURD6FM8QM0lnS25zyvqRdvuvAoefc8Rya+
	 h7wHyJtnqhcPIuRhi/ueomZkxwLCl6036SjmQw+cEBbR4Y7AOkH9pEODm5F7Q6L7RCu+n
	 7TX1bFVxmJG2MoTVsQcARxfIXuAPmjBPngucfoE37DQiTuJe2D+tHzlsMw5JKAPVAgdLk
	 snZRsE5LiEjbkiV2MkxLU0gqIVxAC+xZW3Iq0ufibM7Qz22pLx/YUUKu1a4OBM1ZVwQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797187253;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Cc:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Nh5Dm1IpJIhoeQ+JgR8vKFP/nlPfxy7pPKRR2LT/uno=;
	b=EuIC8HCG+vZUUboQYoA3JidSSteOk8n6M7DFQa9s+9Er2mIBGnssEjNUiwVFvLn8CVYj
	 Ghf5BSLbvEC83P8kRTbiV+/I2E4OXncgOb9bp7lUf7VM/dBVAaUe2mZRm6NzNKkyrUuf9
	 L359+HMAp4c+1VWaYG5avNH//Y2oTbek5iygdoQW0wkWwBVUibW4H9CceuOmr9YX7G21p
	 EWSEArPEahQlQGg74v0tGiUiSBfEMy484MMAQg0coh1HokPaPb/TV9eZhojjQHd5VX2s/
	 Mb6xNsF0bsoZpjKwZj+0lJu/N/TAIGQQywlmbuPaQRqWgwIeJ/zIAAKE5YMOTeQC4ew==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797187253;
	bh=Nh5Dm1IpJIhoeQ+JgR8vKFP/nlPfxy7pPKRR2LT/uno=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=lDUab38OnPdhRQ/9oFtBsG0MdP7a5acy0x1SzlvY/RloIMK6FFK3X40uRp6NK0wOW
	 vSJPAWRWlZCUYrJUIgvYiWIpbvvJcT5MNjGW5IDe9YqqaLUHoSpvaGMkGASZ2aADuk
	 I6HwuFXzPnpJ3JFJZMMujzoZh7N78sZsHYYNlfz3TJ5KjrEyVHZtEXxfl65pxnNDiG
	 Kv44J6TwmWJWaehv/cpxuEp/c/09VwEJqutxltoqhO74g38Vbmj4iKKMugb9lvFo1A
	 DtzUCv0OSyEauUTxj1RceTngy1YLjJ8S0O2u7bkImgJDe4ehCjtGct2udZLl8d4gF+
	 ruf88d3eAbOoQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BC0E940684;
	Sun, 13 Dec 2026 18:40:53 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id CBA3125E
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 18:40:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BCDC7400CD
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 18:40:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5WHc21XrvDgJ for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 18:40:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9A684400C7
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=FtUk1CTi
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9A684400C7
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 18:40:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1797187245;
 bh=zSceg5alaB1ZzXWArreInRFDoO82cSVFW6wcOYlJ8mw=;
 h=From:To:Cc:Subject:Date:From;
 b=FtUk1CTie8vrEhGWMCS276b2cAOTTvr4DWNv7G/q+5wSnX0NGFgOfls0zIYI3Rckc
 qd1VMv77ri2PZrFT0c67sOoSb5Mb39N0cdIdyZNYMLNWayaR7J0JvXERElNI0PJgcv
 SciWnYQ/Ob9rZFHHzs5l25rsEGQNg+3mMUOHaN080300VWdFe3gu5QCgin8398jTAu
 90qA8G0+f0lFBg6I83vdEdkatTst89N5lWmU6bJMDNjePjNoxa3ymyc7nleBIgwLKl
 VhDV1Dd+i0SN9ri109ssc3ClrinU5cuuRZllb23mbXeRwy1eQSnB7sGJShWHqIM6z5
 p4bKKIUvUegSw==
X-KAS-Sym: v3:f51bdf72230551df:BIjV1PK02UsJ16/EaWVcsVgB6ae+yKGRrCcoVAlRZMxUJ
 GbpPfupoxEOidKcOAphjoj/vuaK9QMiRaRSWEkli7c2QyvFzBaMIcDE/N0zQQUhAfdrr8v0XAGY
 Z7y4y/if95zBmfkpgnQ95TQpxVl6qYU+bdQXi87Hh6BVMFnepdb/RcCy79ySQMlfkoS2GipGD8J
 ZVph4dX/zKzDut+FmsmMfIaKRB9CvBwG6Yepe82kMJWar58mH/ILizF69WGyqlSSmzLSFnwcCu2
 WmUSfrbZZ3cUsp6sToQw9+LeaQGoEiU4hSHZYJM8ZOAOuitb7CYqUd4zB5EP+5rvrMZ2tf2g==:
 NE7eZM8HZ7Qffh3bhInzHxhUHUg1jSOBDrSyNyan3zHRwcj055MIyAnMRP1xAxdCXwixPTMwJiv
 ijMVWR/DK96lehVDDrMDWavg7wbxrByb3uSHyhQA4lgzHm8vYvIY0hnCDoMkoFQICAsurHSmrkk
 O7qbr/+kEMCKzq2qopD7hTTy/uy9rI0v8WkKThz3wV2iVuMer7tTsTm2zX5L9NAfY1pDpXkEKq3
 Cv0xuEA24LkT0oJNW8zVYVtEjTMyqdE4d1l2gKFJLuSG6xvQrp8y5El/WzY6G5y/Zp++D4Q/JLX
 pT5wsJbk0jOiwDkyc+mSfZ+koR1KwHrlLIoKzvX8jThLHtNtJOzxt+VsD6qmq+AaL9QUi+1zs03
 w3Qp6O67rJSH2E6uoqqIVU2KP9TD+7tJ9htaQX85ToaPE0eOxV5q+AiDPc2zl+l6qGgEuYbB8ig
 uRyIDMShHAjDKKPHWp3fIlUSdbCE28K4a2DFJkarLDv+IwQ//pHZeKNczGGU4tstnZZvF++ls5M
 UXXT4fdKG+u+5pKHNu2QafdUdxe5yK51VxTM/8LeJdxZx+luqwjIa+5xHVVz2TpaYAcHBs8BfmA
 qhKfSQ==
Received: from fli4l.lan.fli4l (p5b3a086d.dip0.t-ipconnect.de [91.58.8.109])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 837A2A4C381B;
 Sun, 13 Dec 2026 19:40:45 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:45210)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xcoV3-000000001b3-0tQN;
 Sun, 13 Dec 2026 19:40:45 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Cc: Christian Stewart <christian@aperture.us>
Date: Sun, 13 Dec 2026 19:40:45 +0100
Message-ID: <20261213184045.3652569-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: -
Subject: [Buildroot] [PATCH 1/1] package/go: security bump version to 1.27.5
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

https://go.dev/doc/devel/release#go1.27.5
https://groups.google.com/g/golang-announce/c/m-SiZ8ZdQyI

Fixes CVE-2026-97053, CVE-2026-97044, CVE-2026-97050, CVE-2026-97049,
CVE-2026-97048 & CVE-2026-97047.

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Gitlab pipelines passed:
https://gitlab.com/bkuhls/buildroot/-/commits/e08f3d0cc49025ddad3460cec5bd0b2df0efe572

 package/go/go.hash | 14 +++++++-------
 package/go/go.mk   |  2 +-
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/package/go/go.hash b/package/go/go.hash
index 57cb5fe2f0..eac180d0ab 100644
--- a/package/go/go.hash
+++ b/package/go/go.hash
@@ -1,9 +1,9 @@
 # sha256 checksum from https://go.dev/dl/
-sha256  73cfb8571aec0c01177687db87163d46aa20e9779672772891aa17654d9a6099  go1.27.4.src.tar.gz
-sha256  6ecb45737d2315acb0dbbc97ea8e13e7c19d4c796abe8d68907c40bce6f50bf7  go1.27.4.linux-386.tar.gz
-sha256  7226736c2339719cda28fbf3a54d71aa63bcefe376e98cef00034268dab24840  go1.27.4.linux-amd64.tar.gz
-sha256  3392582988a273a87ab5043ee1b2c9c17a2c3c00580bf9326c47a2e0aaaeac92  go1.27.4.linux-arm64.tar.gz
-sha256  e50964c41c6e187375387939e2f380de7250eba44e2259dfeb75c540d9d585c3  go1.27.4.linux-armv6l.tar.gz
-sha256  f508314644fa6f466d1935f8a34f01e7980092a4730bfb9d7fa3ffde81910d20  go1.27.4.linux-ppc64le.tar.gz
-sha256  4e56b1b9f26c649c1f3dc61fd16443d0154bd0860e59a8032b4cb05ac42f283e  go1.27.4.linux-s390x.tar.gz
+sha256  72b8bac669666b1a72706f0703babf8936f316183afd4cdc479adb2a59b34779  go1.27.5.src.tar.gz
+sha256  55e419f43a03c4e560658ffc0ba28b4c7c1e0b7b609305bfc3afebf0f996e1c1  go1.27.5.linux-386.tar.gz
+sha256  174b28eaedab04ef98bf14ee72d24122d14f66fcde618c76028b61d9f88fff91  go1.27.5.linux-amd64.tar.gz
+sha256  6646f0fca41f88090aef3ebbfc2b93a80b33c329f16f8a140302809eea0ebbdb  go1.27.5.linux-arm64.tar.gz
+sha256  405cb7f96e3be002c3751cff0ee4ac18a64358e3bb7c4a33321e91efbaca8b66  go1.27.5.linux-armv6l.tar.gz
+sha256  2583e61e6f328806a95eada232b016ef845e8ee0623c71d796873a6da2fe4085  go1.27.5.linux-ppc64le.tar.gz
+sha256  8c5e9f9734743ec4a34ff91fd3fb6a86343b889d3f28fda409917f1c6e946fa3  go1.27.5.linux-s390x.tar.gz
 sha256  911f8f5782931320f5b8d1160a76365b83aea6447ee6c04fa6d5591467db9dad  LICENSE
diff --git a/package/go/go.mk b/package/go/go.mk
index b7e61f9ebf..e91ef2ee80 100644
--- a/package/go/go.mk
+++ b/package/go/go.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-GO_VERSION = 1.27.4
+GO_VERSION = 1.27.5
 
 HOST_GO_GOPATH = $(HOST_DIR)/share/go-path
 HOST_GO_HOST_CACHE = $(HOST_DIR)/share/host-go-cache
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
