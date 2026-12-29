Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1DC6606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 21:48:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MqkQJ3KW;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=j-ernberg-se.20260707.gappssmtp.com header.i=@j-ernberg-se.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=AFX30maL
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7D03960680;
	Tue, 29 Dec 2026 21:48:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R_iGBQWJq9Fz; Tue, 29 Dec 2026 21:48:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 981BE60697
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798580917;
	b=FAcBJQRxd377JaWiM9H9qJDo+z4WclKbfPI/tJzOvuoFq1TN76SeWCg8A2pWcH4B7BRf
	 9ZhyMZPfbyctiw7eiFvccSVUdEpTtKP6/pXnPlI3hvqD1NBIMN+JQKIjrh23pQR9xTLbu
	 FUzcY0K6Inc68Nw31+IkmLLI0AEc/EddFQKAaF9eMZOolwmp2VmCR29exh5JMIhB5qQKR
	 feyKUg07Zwr4B3iDP+yOnT4TN8Qj2tSnTV0O0RbtUg4ah90MCCUguUh/VlFhFLd0K92A9
	 LXaQr8HlmG3FzDv+wsUD6ziqXRMOyivXy7mi7lI4KzjlZ2wtngAHa2tfPWp3YTc3JQw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798580917;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=3SjEP9Q9g4heXbNvyli6JRG87aqoJYJ5Ef2Dw2C9j6A=;
	b=D2Ha28JNaZHtWH8t6WlKKKKGilqwUunCXPMR3OlTSqmq1JSCbBJfo96p3u00mri8MtwL
	 o7P6hGGPOImujgdsIzwZrLamNfsmAwAHR6o+tbbgliKdQs6EPsmjD4Dperf9pbPePbw2x
	 9OcERmFIRCrleE1Wx3Ty9jnWpH4apVvkMne8Eq85YigDqlyyavMnARyRcmm7isAX+kp+y
	 hfz+XRNC8FdrjJL4sb5V3DNyxhJ8Q6TL4ihfrMpH+QPohS08uZLzEk+v9IeZmagdU5G88
	 blNg4PrTtVEijWPnY1wPU0Hni7dka5zZFKhbjj3O7kW4tp88sAzmJBs3zQOX+sDG4Zg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=none header.from=j-ernberg.se;
	dkim=pass header.d=j-ernberg-se.20260707.gappssmtp.com header.i=@j-ernberg-se.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=AFX30maL;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798580917;
	bh=3SjEP9Q9g4heXbNvyli6JRG87aqoJYJ5Ef2Dw2C9j6A=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=MqkQJ3KWaVFOP2SZpkEk1F/rehxbQLK6KV+qmsilIYsdhDd8kTvPNX6D7CV/8SDbi
	 +fSI+tPkSrWBK9CjQWAj4fJV354SRyl7QH99JeiVHIMvPrXSB3SeBEUGUVv8iFFRTr
	 yBp/EO4I/EBY+n78F4ONvZjLfLEkpNLnQjhu9pF/tm0Tt5sq838ifSJS0rezJnUFEH
	 49DtaWuCjozCZRMaG+g3EUPdUvJBY2jWpu+oFv6Q2ng3o30dO0+nZZ/X2U8Bi6iP3h
	 UoAMAnZjRJlgCN8Zs7VuPimygugdMuebgD+KlLO5WR//sxRbq5H/5b/LOu6SGnrhIP
	 cB+NkyEfrfXSw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 981BE60697;
	Tue, 29 Dec 2026 21:48:37 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 66B0E760
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:48:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5774660697
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:48:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mB6T_8RRYU2K for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 21:48:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 7780660680
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::231"
Received-SPF: None (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::231; helo=mail-lj1-x231.google.com;
 envelope-from=j@j-ernberg.se; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=j-ernberg.se
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=j-ernberg-se.20260707.gappssmtp.com
 header.i=@j-ernberg-se.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=AFX30maL
Received: from mail-lj1-x231.google.com (mail-lj1-x231.google.com
 [IPv6:2a00:1450:4864:20::231])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7780660680
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:48:32 +0000 (UTC)
Received: by mail-lj1-x231.google.com with SMTP id
 38308e7fff4ca-3c4a50a7f89so43561131fa.2
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:48:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=j-ernberg-se.20260707.gappssmtp.com; s=20260707; t=1798580911; x=1799185711;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=jdCEqouvhqpopkULY893YrShInHYDcJD0hpRdt//fRE=;
 b=AFX30maLTFEIv+pN1Zpc1qYUhhXPaQKSEMWmqAMqK88P8lJSgpsZU3WnhwzcrU5ZaL
 BvnzDhspbbR/A6gjT9wjQnIyeHeF5v87myvDI0oRyG/OgiSjW8cNMeL7WpGfs4avsds6
 3RxlIYaNhi1I53Lh3z0JRlGZnlOC+g5rbBD3/XRf1VANR20vPWr3P24y3WH9cUne2X01
 5d4vMjLTmrRDoU6PEsAo09eqQfV5oPbBgm3f9s/zWy/fzWIwOuk/30uGgm3IGJHo7iCG
 n9FnxGiu2OTgKMJx+g+FV5HsSZsUMX6SnOQm3v2XmRUU8JWT6PHixkGMcg4EB/y1QeUa
 vw0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798580911; x=1799185711;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jdCEqouvhqpopkULY893YrShInHYDcJD0hpRdt//fRE=;
 b=Wa8RQmcxuoA6ejvGtxcM1eMBsyobTb2xIHATlLKPVjjj3qikwvzh5nDwnxALCprYeO
 ikHl1+od880AT+lymcgbM5DWNQjHDUyJIqnm0WbK5AciVw2gK4OlcAWJ4EdYp1dc6jG9
 qSdMIx4KAGDXX3IxPYDbf/CGToaOi1BYa8dV9EEmyfhpaBc1ZGwExJg7aq9zLzJCzM+n
 2eGTBreJrKWtaFmjnpHqynoryFcVbvNdIBz4Vy0elT+GDnOgvXScYhGgXp/aL0EQcXgG
 kssuU2ObymjGEurvsjiIJxTp7JQLRoaHkZNo0OV0Uv5fE+Aq+vsen9AnoytGKQ+zgcEt
 syFA==
X-Gm-Message-State: AB4q+uHVM4eq7PkoKUdNxRCuN2jzktje9FCH2xur+phSHI2vmHe92YRi
 tzKHMY58jZ46UJnd1h8RR7wuHSXc7tsdfXyDOjqc2OWqcTRR5zpZBxalqHmVlOxE+hTm4xSAzeR
 XPgKlXlw=
X-Gm-Gg: AZFdTZf9pjpuFTd4itO8dTxfZzBUKJdcD6zFTvcn8m8JEtg799PAoT3VDWxelyKO3b1
 7pqqk+re6AUAt28gyN6w03PdKzFep+ml1aO0wwY6IptULgCUtPrnzqI2aV39rZprxxXkYj8P5TF
 oaMawC5QdjValb0hUD6VITnv91di+BpXIhr6Gr3eB1X8Ic5DWV+xHYYWEPhxuMdI6Xd4cpM17fg
 AcAtz9ufCNbOSw3ME3/0fQfLUE96Pn7y869Gz1bnWJSgtLizo0hz34wlFul3iV6L8cIt+OzDpF8
 sazSmROAUQaeS9/EoMq8UzWv4x87JwO9cSJHdcELFRr0JOwTykQyc7wrDCuIaMl+9IK09ZEdzCA
 jTI8++rGlXBKx/vqsbDSl/ssk96awI4/7oMPc4DhdTMuR6xaj0UBc4wrORtqkIK8swR5APueGQh
 k33D+W2crtGrqiWJb4HK784n3dEIAWfi2Td+VPLyc9beqdB22aK+FXduWD/0c9mtuUQzPsOXkgt
 bGurJiQtF2pFl2Q8MOS5dLnZMSKV15BFHmM/yOsmja7XVwEyCYYiS8hw/+dJjoN49i3MJSUjpG5
 D8Mnt3pzkAVE29NhH4w2e7Ki8MxclAdQbpo1lUVvPCVpX8n4BIWLdps1gzRtub89viwVMwE4kWT
 DXHd1lAJCDKF3eSKvgKJkBrWq7+7lywf7jlbA8lOI2UrnvvB10gwzvZ+6NtYenzmL3+DEO32WN8
 4XYztbLOdUUt3eqbrA5g1+ks2MoR8=
X-Received: by 2002:a05:651c:150f:b0:3bc:6570:a26b with SMTP id
 38308e7fff4ca-3c254733f39mr52069961fa.23.1798580910529; 
 Tue, 29 Dec 2026 13:48:30 -0800 (PST)
Received: from localhost (81-230-186-228-no2360.tbcn.telia.com.
 [81.230.186.228]) by smtp.gmail.com with UTF8SMTPSA id
 38308e7fff4ca-3c290fc1e57sm55431401fa.12.2026.12.29.13.48.29
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 13:48:30 -0800 (PST)
From: John Ernberg <j@j-ernberg.se>
To: buildroot@buildroot.org
Cc: Bernd Kuhls <bernd@kuhls.net>, Joseph Kogut <joseph.kogut@gmail.com>,
 Romain Naour <romain.naour@gmail.com>, John Ernberg <j@j-ernberg.se>,
 Adam Ford <aford173@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Tue, 29 Dec 2026 22:48:14 +0100
Message-ID: <20261229214816.576530-1-j@j-ernberg.se>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 0/2] Drop libglvnd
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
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

Hi Thomas,

Apologies for turning "a few days" into ~3 months, I ended up not having enough time.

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
