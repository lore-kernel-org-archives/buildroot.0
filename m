Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08C31606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 23:24:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=W8kHbv4m
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C76B480BE2;
	Sat, 26 Dec 2026 23:24:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0nmx2QB_tYDH; Sat, 26 Dec 2026 23:24:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org EE76180AE7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798327466;
	b=Nd1G/E2VGDLrYPu9GQSoYqylv/X1i0lgaMxXKNkIX77avFXBnNYJZIQieKrhvKvmzA1F
	 AA/vGJ92mU6/EIdMiL6nRv4TAEpYoT1geoBruOPG88Q7GlR7f+x3wgva+96zsxK/FZRov
	 NuEhuIDFafklUZq45xZrPA5m+8nR5X+XmRD2UnTD1pyecVP+JDNqOEQl7agPRb3OBqRxg
	 KwZOsgRTx6bTw8EF5aVj4/f1FAqQN30KQ/2AIOQBS/yEzZ3qlSyBG2vRL+vXlR6mTtQm8
	 SveDSfrKKbidPKY3StzL1k9aQ+1Mb+kPXEJa5tZsKZ4EiYwy+LQ/+BaNd1Ejedl4/rg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798327466;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:From:
	 To:Cc:Date:Message-ID:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=V/nOxQArY6u9FY6fdOkf1oSEttIWJjvwAZG9lT7kurw=;
	b=P7ZPD68tznLX5vPDEwBxcelpRxgpvD/LuoiTltc0lbxFzjekflTPSsuVok5+UedIRqS5
	 YJk9Mvkj8yobJJje28ikusEoU8SVBWyW13KVZwI13d4ar9pNJvq4U/31IvEQKXm5LLkoc
	 NJU9yhMNjPtnwnzw02ygBoSxPs5pL8h0yQUvqWqKxc3u5o3CU/LdwYwH52oz8Ilk33Aym
	 fAnHou+3M3ficjRz64rfOs/R1D9qXncS0xnrQEIVcka85BDlml+duYN6/AM4jebiWZ6NC
	 GJq4I34RHRe3VecM4l/DA2pIYv4jF60lCHUKDyzd7apEQfyEBcbnpJWUoKGsTdVbTDA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798327466;
	bh=V/nOxQArY6u9FY6fdOkf1oSEttIWJjvwAZG9lT7kurw=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=W8kHbv4myt0JXzULJVc9xmJakGOzgWX+Uxx/HiVttQdBGoUuhNK2YIqaoJJLRylHf
	 O2AKzFDoWd+qTCvGVZ+79moU9i4Mgz000argOzsw1t+/rwE0KYHidV4WnwjSquQeBk
	 33uAL8gf2Cv46sfVENU6HhNm+so5U9P4cvZroTfOnzQGbhS+IppYKkgRZCgeh/q2jZ
	 STZCh6yy2/SpuJEM+Ek4748LxjAdHMkwaHcDA/PREnBgiZvOA5MIRY1CmQ+Z+vz1/m
	 f05D0XeXJZS+dSdvCBz00b5d0+MUMYWkqNH/6iH+iuO6M+l9pnw2mntn5pCemozgnZ
	 iWBh4Ozm+/vBQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EE76180AE7;
	Sat, 26 Dec 2026 23:24:25 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1D13749D
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 23:24:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 02EA240087
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 23:24:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K-fYlfwUMeMb for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 23:24:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 2B32340068
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=77.87.242.242
Received-SPF: Softfail (mailfrom) identity=mailfrom; client-ip=77.87.242.242;
 helo=harvie.cz; envelope-from=tomas.mudrunka@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=gmail.com
Received: from harvie.cz (harvie.cz [77.87.242.242])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2B32340068
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 23:24:22 +0000 (UTC)
Received: from anemophobia (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by harvie.cz (Postfix) with ESMTPSA id 353D8180144;
 Sun, 27 Dec 2026 00:20:56 +0100 (CET)
From: Tomas Mudrunka <tomas.mudrunka@gmail.com>
To: buildroot@buildroot.org
Cc: Adrian Perez de Castro <aperez@igalia.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Tomas Mudrunka <tomas.mudrunka@gmail.com>
Date: Sun, 27 Dec 2026 00:20:43 +0100
Message-ID: <20261226232049.348467-1-tomas.mudrunka@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 0/5] package/hidapi: allow building without
 udev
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series allows to use hidapi (libhidapi-libusb) on systems without
udev, by making the hidraw backend optional.

To do so, the package is converted to cmake, which allows to select the
backends to build. Before that, the bogus libgudev dependency is
replaced by the udev one, as hidapi only uses libudev; libmanette, which
relied on hidapi to get libgudev, now selects it directly.

Existing configurations keep building the same hidapi libraries: the
hidraw backend is enabled by default when udev is available.
libmanette, the only in-tree user that requires hidapi-hidraw, now
selects it.

The last patch adds me to DEVELOPERS for hidapi, as we use it in
production on systems without udev and I'm happy to look after it.
Feel free to drop it if not wanted.

Changes v2 -> v3:
 - rebased on current master
 - patch 3: drop -DHIDAPI_WITH_TESTS=OFF, that option only exists on
   Windows (noticed by Giulio Benetti)
 - patch 4: add Tested-by from Giulio Benetti
 - no other changes

Note: Patchwork attached v2 2/5 to the v1 series, so the v2 series is
shown there as incomplete.

Changes v1 -> v2:
 - rebased on top of commit 74def2cdd4 ("package/hidapi: propagate
   dependencies of libgudev")
 - split into separate patches
 - libmanette: select libgudev and BR2_PACKAGE_HIDAPI_HIDRAW
 - new patch: add myself to DEVELOPERS for hidapi
 - drop HIDAPI_SUPPORTS_IN_SOURCE_BUILD = NO, not needed
 - Config.in: use the usual "needs udev /dev management" comment,
   simplify the default of the hidraw option

v3 tested with utils/test-pkg:
 - BR2_PACKAGE_HIDAPI=y (no udev), on bootlin-armv7-glibc and
   bootlin-x86-64-musl: OK
 - BR2_PACKAGE_LIBMANETTE=y with eudev, on bootlin-armv7-glibc: OK

See the v2 cover letter for the wider v2 test results:
https://lists.buildroot.org/pipermail/buildroot/2026-November/816662.html

Tomas Mudrunka (5):
  package/libmanette: select libgudev
  package/hidapi: depend on udev instead of libgudev
  package/hidapi: convert to cmake-package
  package/hidapi: make the hidraw backend optional
  DEVELOPERS: add Tomas Mudrunka for hidapi

 DEVELOPERS                       |  3 +++
 package/hidapi/Config.in         | 26 +++++++++++++++++++-------
 package/hidapi/hidapi.mk         | 18 +++++++++++++-----
 package/libmanette/Config.in     |  4 +++-
 package/libmanette/libmanette.mk |  9 ++-------
 5 files changed, 40 insertions(+), 20 deletions(-)


base-commit: 8df0768caba9abd736b41ad97ef5d77043eed4da
-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
