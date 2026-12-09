Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F7A606A31D
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 06:08:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=i2yxYDMr;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=VfsCLdZ1
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4F30F606CF;
	Wed,  9 Dec 2026 06:08:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id drCh9cUP26r3; Wed,  9 Dec 2026 06:08:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2281060720
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796796536;
	b=fJ9ExxS4Kb2gQB//8VeBk11rL5yGgsNkChgPOWAas5SM5M0wNUl2WPmZNJfenFg51eEz
	 tUEBmmqRE4BoQU0KkKkhY+SaBhC9OXMKOGSrYT8ICoTwmck/2uRITWLvApeweeJDtc+Ws
	 a+2ZjX3vwaV+Xt+NcBgyGcmPKSleB9rd0WCson+PG/EOvuSYlNIgR7AgBwCBQSA6FcjtJ
	 Q5jd23KmqBRPpV4dwH2Rv5XJ5x3jXnoJRqZqSLTEWgcysZNRtwUMnVxGMVLYTPCEQhqF5
	 ndHx8ovqyQ8Ms3JtYi19S1yzojPHIqM+4JdD6ENnhvI0UlqBmAxdiCfWJ0W+pRK9m+Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796796536;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Cc:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ZI9di3q5LO4Z8DjzL6icxnJFeq9dg/yaBL6XzVY5Lh4=;
	b=dwk4hcqpQXoNpqZUV+XuroaO1lN1n8vdZ6RcNQidu15GPDeuMr/3p13qrpPDhz+zJVs+
	 MrGj5SroB4wNud1LYn47pRFnYplRi9+CTNCCcbW27kHrVZFaF1+HunP8W9nVqFyK552cJ
	 cJ5FQMTggfu6GCj49QWOwYzBwp97rgMrdu4UeBuTT5V0/yXHLLYcjhfJTybrGLaH/0Dnd
	 3i49TRfPlMp03Bk1IGS+5r1tVMnaBdAeksw+4agSKkHW5d0xKe+A0YvCeCvfcXWlm8T9F
	 lZlorwVdHkZ1e/H84n5bUy2Wzz29HL2YqAv9QxgEVaKAAC1x5ElzEOe0dS0FzyADyEg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kuhls.net;
	dkim=pass header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=VfsCLdZ1;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796796536;
	bh=ZI9di3q5LO4Z8DjzL6icxnJFeq9dg/yaBL6XzVY5Lh4=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=i2yxYDMrcc+kZ3VAcKXfOfEHKOUaaHWhFG0JDSJ6jMXrVVILfGcKR9A5hAucqGxfn
	 ELAS4iN4KOfyNsQdYETFll9c10aUtDy3V2AWOC99fKgPyEh02SldE35Lga2sFtKVVo
	 U38rQVmnMLBkesrGDlqPkpjKBlhLYX1LS+R9m/2E0L1dz3zfdQ3FBewS+dJi1vK3kf
	 ATq03diXCL+tI6GegutH8kZrMKYJVqhIyGwgBkskXdBtW85CIfEQdG2KE+pPlUV0GL
	 +T5wnrdIc/PW5RKtV7VuRZa/BkhFbzGRhAPskB42//OCQiINYae+2JuiRbVSoVrmu1
	 HZ0/NNF6svZWw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2281060720;
	Wed,  9 Dec 2026 06:08:56 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D31711BF
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 06:08:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B820160720
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 06:08:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wEnJKEPbyZmE for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 06:08:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 800E8606CF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=VfsCLdZ1
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 800E8606CF
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 06:08:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796796528;
 bh=ydmlfq5iqa558Fo2d7GX3gZ7ri+Vo3OKBadTdGdCIxg=;
 h=From:To:Cc:Subject:Date:From;
 b=VfsCLdZ1ijyDFZyTqTwNo7hn7kEO/P4xgyvo4JntjXs38lukTiXQ508GZCS1DdrDT
 iqCNJsMdyVn64SHltr0zRzS1ehuoEyeUiKpYklOWwGcANKCXbjyCO34u5aBO9UL5t1
 UM/5LZH9VsIWfw5f3iYHQVQHwPLNfn6Z0a3qKvRnlFipEOTr/5cLRa5zgjHp8cDcCL
 TmXHrijWeqG1+IeUD5ncxEYlnUWGexn4g+HFYrYUTBr7MTxf7efxvYx7HrHV/K/kgz
 S5SPFKmHyKEQbJG03FI848dU7Hnqr90M2NOUTQHG/CN5VgfbZWeci11wIvTTSUEkzm
 8nrC3SW2k4JWQ==
X-KAS-Sym: v3:f51bdf72230551df:NbmY5SOtvNjWRsELUNJXNmJPxBDCKviZeLI+gfCXzgUcB
 8GVRRckUHFMNOihneRkQNem+zPKjhx6iSBeilgX4p63cbXtsD/Kvc6AqTFcT592fAxFLAotN8d/
 /5nftJWL5PV1PMV3jeQFmKW1eY0/UBNlLVJCIO87PnvdVQLjsPxHb2uPIHuw+I/z4bR4FtzHMMS
 k9a0PqM/M/cl9ay7hpopKu/IZS0lNPD3W29MAk2M5X5rFUbyqzDW9u5ZIb5ajMMsY1Akg+YJHKV
 c89gY6BCB/CmTxIPiRR00LDCr5ZZ80pgNfCYlPfQs+h3eOt3wCjsrH9JhyQiT+xJ69uLmQLg==:
 pvmGnT+ncoYUzp1WcluZTByUwvLQndKis+ma8kySSXrsESyKbGM7SPdNmBz0DS2YexMcTToQuXT
 28aVRuLfGhkQ6B8Pts+TPMYhvF37S5zJ1ABxd3jiryBR9ifu+0+a3CtxNsc5kRmXWsEWDYl+Uhn
 jmNTiAAjJ4IqoXRfch/T0J2ncy+AnEvTzW6uIvJc0f/UpQ55TWpJLFr9hsUq1+hYcML9DN461Nu
 5YZgnN00qtqfCPQKJWBt52sB3Iph988SF+KpcCvpqEhcZkoW2M01Kk8xgNgAnbSDLJT7Ui1M6hj
 PQmIU8/Pz8HZb0CtTWjlnmKUuOUIci8SzIFj09cU25P1KugqN3u8w719JY4QAk4kohYTDOrwwd7
 VJi1nsK5zSdee150lmdApWbgnqAYaBOtgCoPF/ExDdLenjuC0fyzyYa5fTHhpsGnaZUrMkyyVNp
 0jKbJUdUQ+PZYQ45+GlLoNBbpKGbFHcwSdDg/vuSYjM0MEfPh6tivTS3rIjTy8IZIwBCJFBS79i
 xynHAZ+V8DXMay2/ysjJKWDdXr3QDzm8Zop8Uqx0kT44/7+L3XrZsN1GnYFnsGvd6NDrxg/z+T2
 s/EWyMBWsXxCvzQ8BbVjVdhVHZct/EC574ldPq+3WToODNXDwbQHHxtf0hvu
Received: from fli4l.lan.fli4l (p54a1b917.dip0.t-ipconnect.de [84.161.185.23])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 5DD4EA4C0387;
 Wed,  9 Dec 2026 07:08:48 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:49726)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xbAr9-000000006EW-4Ahm;
 Wed, 09 Dec 2026 07:08:48 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Cc: Joseph Kogut <joseph.kogut@gmail.com>,
 Romain Naour <romain.naour@gmail.com>
Date: Wed,  9 Dec 2026 07:08:47 +0100
Message-ID: <20261209060847.195839-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: /
Subject: [Buildroot] [PATCH 1/1] package/mesa3d: Vulkan imagination driver
 needs pdsc_precomp host binary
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Upstream commit
https://gitlab.freedesktop.org/mesa/mesa/-/commit/a1c75a99f4dddf9473121ed83b0e391697de7e5f
first released in version 26.3.0 added the pdsc_precomp host binary as
new build dependency.

Buildroot commit 1b4f8a19a17639d7c49f263ce0a881032b8342ac bumped the
package to version 26.3.0 causing build errors:

Program pco_clc found: YES (/home/thomas/autobuild/instance-0/output-1/host/bin/pco_clc)
Program pdsc_precomp found: NO

../output-1/build/mesa3d-26.3.1/src/imagination/pdsc/meson.build:32:22:
 ERROR: Program 'pdsc_precomp' not found or not executable

Fixes:
https://autobuild.buildroot.org/results/ac7487b73ba19e9685601161ab2f340da82b612e/

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 package/mesa3d/mesa3d.mk | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/package/mesa3d/mesa3d.mk b/package/mesa3d/mesa3d.mk
index 1f20df6344..59b549eb63 100644
--- a/package/mesa3d/mesa3d.mk
+++ b/package/mesa3d/mesa3d.mk
@@ -369,6 +369,8 @@ endif
 ifeq ($(BR2_PACKAGE_MESA3D_VULKAN_DRIVER_IMAGINATION),y)
 HOST_MESA3D_INSTALL_PCO_CLC = \
 	$(INSTALL) -D -m 0755 $(@D)/buildroot-build/src/imagination/pco/uscgen/pco_clc $(HOST_DIR)/bin/pco_clc
+HOST_MESA3D_INSTALL_PDSC_PRECOMP = \
+	$(INSTALL) -D -m 0755 $(@D)/buildroot-build/src/imagination/pdsc/pdsc_precomp $(HOST_DIR)/bin/pdsc_precomp
 endif
 
 define HOST_MESA3D_INSTALL_CMDS
@@ -376,6 +378,7 @@ define HOST_MESA3D_INSTALL_CMDS
 	$(INSTALL) -D -m 0755 $(@D)/buildroot-build/src/compiler/spirv/vtn_bindgen2 $(HOST_DIR)/bin/vtn_bindgen2
 	$(HOST_MESA3D_INSTALL_PANFROST_COMPILE)
 	$(HOST_MESA3D_INSTALL_PCO_CLC)
+	$(HOST_MESA3D_INSTALL_PDSC_PRECOMP)
 endef
 
 $(eval $(meson-package))
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
