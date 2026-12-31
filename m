Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14899606A683
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 08:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=d+kENeLn;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=j-ernberg-se.20260707.gappssmtp.com header.i=@j-ernberg-se.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=inPD0uWK
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 382D360757;
	Thu, 31 Dec 2026 08:51:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1NB5eUiIheyX; Thu, 31 Dec 2026 08:51:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 4EA5260707
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798707066;
	b=K6sgdvYVbdVzeK9hsa3RPb/xXfB0VKOZAsYSKIBmLqFy9WXUWOly/nlZIkndOvhTvYS7
	 pZhZ4d93D8PLTOTFmRMmYXkeC9okNMrWE5HD2uwGXanvBjq+kgikIw7GrfBq0tfcV/5tR
	 9tgoJ1h7whVzsqu3VRKt2hTfSvs0cOoBOKwLyK6++M7vICgEm7asMB5+5+5EhASY7qI5M
	 GUms/eY54NR/1rLQPhEZOoGexY9ATK7hvY3rKIq4ExgRzDEvvYyOak61XQI+HFCr5OFkN
	 2vYs+nWr8mPbHab8UJNQYetq4C5xzn0yQ+XF6q8b9qbbkTfCUTDwVpDM8aeCrC+K9fA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798707066;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=EeTfu+9CV84+hF0LImUF5FSasXyD4Ev+j/MFHCfXvXE=;
	b=D0Z4dBelWBPOzuvimtQPnAZ72AOOA/bsEnW917CyTCE4Dis2z6R5/B0hmhP15cYYuiVL
	 RV+qBjZXyRYePcEVqx2lZZiV+yeiLtFpRB7LvvfLXCSLTdfJyIISfwGVk7sLN2DSxz1zf
	 F45lJHJjY1whq/9eePUQMt5s7rLJwwsa3Fqd+/A4+1Z3LvOHSB19qugbb3HBRezYPVRNN
	 G9rnlyXnuScG8RbvKPIQXJCKmseND0J5IG+he8TzRnzgEQF4+LMD9BhZpPgp0+xi92bG4
	 eHjtCTjooJ0IqqAtYXmTclk2mSygGRJHNYlCmgtARWLYDfg07Ec89PfPjqqzADcv89A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798707066;
	bh=EeTfu+9CV84+hF0LImUF5FSasXyD4Ev+j/MFHCfXvXE=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=d+kENeLn0/o+hTEE05sCewa4HO6gGY3uzGM7zfcsTeX6yD7EKlUbrgYjVm97b+Qy8
	 eYSiPjcyUrydtmfIxAFYP1HbfJiR6cBSRfzO1cezOorOLwigANfPlL4NsA9JxXrG5b
	 0A0lglgJrxlfWU5UuYgA8MQcrEsluFUA9ZPg7VdJMizLIPmXD2M+oOe7CoL3LkHdgg
	 6Ht9tpPvX89YkA82fWf5aOgj8Lp2yKo2PtYwnmYl3593Uk3mhPo28wXQ8WGuJRkNzo
	 Zlbv4AUUC1dIGo7eYXohv3Ul0ZdpAIDaCjnNeaw3puSWRgKbL82e8pdrMFPDf/rKc/
	 N75CjWHTo55mw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4EA5260707;
	Thu, 31 Dec 2026 08:51:06 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1F083E95
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 08:51:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0FD27400A7
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 08:51:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6OlMD8K_Fdpz for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 08:51:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 266D940042
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::12d"
Received-SPF: None (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::12d; helo=mail-lf1-x12d.google.com;
 envelope-from=j@j-ernberg.se; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=j-ernberg.se
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=j-ernberg-se.20260707.gappssmtp.com
 header.i=@j-ernberg-se.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=inPD0uWK
Received: from mail-lf1-x12d.google.com (mail-lf1-x12d.google.com
 [IPv6:2a00:1450:4864:20::12d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 266D940042
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 08:51:00 +0000 (UTC)
Received: by mail-lf1-x12d.google.com with SMTP id
 2adb3069b0e04-5c5d8986e6eso3880514e87.1
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 00:51:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=j-ernberg-se.20260707.gappssmtp.com; s=20260707; t=1798707058; x=1799311858;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=52srrD3ukmgNhL5ed5LFNWVljpZMtFtoGRkASTZASro=;
 b=inPD0uWKcwO2UXzj+VaV0ILeSdu72ZPr89mKf5pIYef3685U4Ezxk5t4+zIAkJzfix
 xeW68N8z+oDmh1YurpHaBFF6492h7znsXHaqSHFiYl+sru5FNsHvkurHSTGRFQXtEARD
 Ojwjh6kervYzI7aeEIX5yeFAW9mu53D2sshaIpv7In2+AWUI5vk0/wCFr1aLliv/96V7
 T//aaR7TnB/phyOzQGD5yHJg5t8CqlESrgd6aH4mgifluEyrfyxB21c+gTB6iTURb3kr
 K5BoAxBWfdRMVZnYeD7PCMxuniM7oLg+1iEWCEilPFFJ/V3v7HvCjcZc53lPcfPuMd7B
 7lBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798707058; x=1799311858;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=52srrD3ukmgNhL5ed5LFNWVljpZMtFtoGRkASTZASro=;
 b=sP7IJtqUgLpgrPTI5vGo4pP9FUYHTsqmRMSD7dLYq21WG3ZHo0Ct7KCoA7gnkuD1YX
 nmZiOTNqnJKMnWQo5r7RCkbunt32WxruTJkR0efroPZjcWN/xCrY1r6NbIaifCzq/0za
 LkzGTps2tzSoHh0uvlQLZbTtbvH7g2rZTDUON6MuB4x7XJlwoLCenyBfKnYvY/GU03kB
 6wTJm6NoV6i1ls2qdfywaGiJxOeDWMOsA/veMs6+Z95qSezy43u/Sbk2ZFqJYFYFbz9J
 btc/ybJvzcLre3FxLwV4/HunXQuOdTLumkvBAWniv/NuT9vkZZuK08YeewtAjyPJ9td9
 T99g==
X-Gm-Message-State: AB4q+uHBCsIbKiwrhHIzGqD5INWQZ9bEc3hmo6PYCBsfART34Q2Sb/sJ
 HebPPovsxywTRN1VQGpoSlJIxGy2VsjD+fBPEp9AjttPFRfm8/1CJ5SCmCySVTM+OAAzwkxE/bn
 2y8I2lvQ=
X-Gm-Gg: AZFdTZcbatjfkyqPBmhnqfvov9lNFHyCwtJQmiSAVncs/yD9EnBF5Fh4Hg2h32tSGIf
 lQVV1ztaPLYH1ZUzf0LtadRBYz46Ez8D5UPZdFsfuw+8CURtmoUWVXs5+HewXUuN5xfDJczVaRi
 CksVLbSAhXBJYnV/At/hp+wAzQqaF5XPMoYvOf1zq7Ux1O2X8indjmk3Z1XwDoEKr1nS2WTdxXT
 iwYYYdCEfoLfzoTdYGOi501nXu/OMTkZI8ATFSALYKdJvd8VjIx/pF4ISK5WPFhjRn4SqROMBKI
 76BZkIZKHrnBWfBZU11Cezse7yiHEZGR1FoIOUwcrB/LkQYJZsPqRa5mgfhMuLHuI5U0giriyhn
 4ZfumDEH0+cyOZcZwjmhn4Srqtf7bYYDQmhOfpPKxrCTjpCajJgYMV/FEcUlWSTyCmn3BrYZpAm
 0bHAqidzLOBG54HRoV+jvbhgEbwzukhyr5d+8g68G7vXoJFqboSdQ00EsrwfHjKjvXluRvM5/bO
 +JeuNBImzj6Q01eVHSdakUgx49AVIgKaNFnk9DUuGZ/VyJdQjM/ZCDTSUiEjhUIYnE6XWqntcJf
 /J5MeukPBAOw5Fho+ZczTCLtkIkkwTiT040eZ6dbNhMDFSMd1Tdj8I60zE1vyv9FdF+rv/Mr32K
 sVYvTXMOaipXaOzqdf2oNSqaY8812xjdVPCpx7BLXijMC9i3y4sqYQnItuVTh6bwxSDpqlwB9Om
 M1mKEplykM51uBYHCa3xSqgz/X+wN1
X-Received: by 2002:a05:6512:3e23:b0:5c1:5a40:ad5 with SMTP id
 2adb3069b0e04-5c5a3ae5839mr6601812e87.5.1798707057880; 
 Thu, 31 Dec 2026 00:50:57 -0800 (PST)
Received: from localhost (81-230-186-228-no2360.tbcn.telia.com.
 [81.230.186.228]) by smtp.gmail.com with UTF8SMTPSA id
 2adb3069b0e04-5c57e8d66c3sm6512439e87.7.2026.12.31.00.50.57
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 31 Dec 2026 00:50:57 -0800 (PST)
From: John Ernberg <j@j-ernberg.se>
To: buildroot@buildroot.org
Cc: Bernd Kuhls <bernd@kuhls.net>, Joseph Kogut <joseph.kogut@gmail.com>,
 Romain Naour <romain.naour@gmail.com>, John Ernberg <j@j-ernberg.se>,
 Adam Ford <aford173@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Thu, 31 Dec 2026 09:50:43 +0100
Message-ID: <20261231085045.847188-1-j@j-ernberg.se>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 0/2] Drop libglvnd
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enabling the package as a LIBGL source will cause build failures in
xserver and xwayland, with the following errors:

    configure: error: Package requirements (fixesproto >= 6.0
    damageproto >= 1.1 xcmiscproto >= 1.2.0 xtrans >= 1.3.5 bigreqsproto
    >= 1.1.0 xproto >= 7.0.31 randrproto >= 1.6.0 renderproto >= 0.11
    xextproto >= 7.2.99.901 inputproto >= 2.3.99.1 kbproto >= 1.0.3
    fontsproto >= 2.1.3 pixman-1 >= 0.27.2 videoproto recordproto >=
    1.13.99.1 resourceproto >= 1.2.0 xf86driproto >= 2.1.0 glproto >=
    1.4.17 dri >= 7.8.0 dri3proto presentproto >= 1.2 xineramaproto
    xkbfile  pixman-1 >= 0.27.2 xfont2 >= 2.0.0 xau xshmfence >= 1.1
    xdmcp) were not met:

    Package 'dri' not found

    Consider adjusting the PKG_CONFIG_PATH environment variable if you
    installed software in a non-standard prefix.

and for xwayland:

    ERROR: Dependency "dri" not found

Since the package is not integrated correctly and doesn't have any real
use in buildroot due to mesa3d being the only provider, the package is
removed.

Cc: Adam Ford <aford173@gmail.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: Bernd Kuhls <bernd@kuhls.net>
Cc: Joseph Kogut <joseph.kogut@gmail.com>
Cc: Romain Naour <romain.naour@gmail.com>

---

v2: (see individual patches for detailed changelog)
 - Fix incorrect Gallium VAAPI config logic (Joseph Kogut)

v1: https://lore.kernel.org/buildroot/20261229214816.576530-1-j@j-ernberg.se/


John Ernberg (2):
  support/testing: virglrenderer: Don't depend on libglvnd
  package/libglvnd: Drop the package

 Config.in.legacy                              |  7 +++
 package/Config.in                             |  1 -
 package/libglvnd/Config.in                    | 51 ----------------
 package/libglvnd/libglvnd.hash                |  7 ---
 package/libglvnd/libglvnd.mk                  | 58 -------------------
 package/mesa3d/Config.in                      | 23 ++++----
 package/mesa3d/mesa3d.mk                      | 24 +++-----
 .../tests/package/test_virglrenderer.py       |  5 +-
 8 files changed, 27 insertions(+), 149 deletions(-)
 delete mode 100644 package/libglvnd/Config.in
 delete mode 100644 package/libglvnd/libglvnd.hash
 delete mode 100644 package/libglvnd/libglvnd.mk

-- 
2.56.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
