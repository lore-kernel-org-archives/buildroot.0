Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA91C606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:36:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=oZGrOU6l;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dx0vyArY
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B839380F22;
	Tue,  1 Dec 2026 02:36:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RK_LtMwszn6Q; Tue,  1 Dec 2026 02:36:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C3EF180EFD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796092584;
	b=iqSsBNclYlLlqgW4qIhj3yUgjZ/wtYD/aFWv27Qg6czU1sk0oaa12hXgHyES4ppwOrqK
	 H5pws/wS2X8QlBSs6jLqB9he9hgA99XZQRDyRO8Ck8XAQBXqBWshnfXSeJEfrzKAlATHo
	 t1yIY11HaNl8lkWUCpDQI0zM68AjeoyEgOYlJkSt56II4ooLhp7no7/kcTYC8oEVRxfpG
	 txEJ6b+p0ezeltPbrWFgnYl/pSuw6WEy07/NDUt6stXqtAXR9XAzlaRInsfGFd+KcdtnC
	 wkteuRfOep4JFVagObTG7N6jrhWaltYt7Nh951DVN4iHD/b7dXnFvQ++/2IpnALyE2g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796092584;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=aeSdpiMILwk6HDpMRETDxAItmWPxZCpNAn43GH+Yspk=;
	b=sa8Sw90ZRl0g9N7o8zNkTQv6nzRh9T96j0UQ88rs+MfS8pSRnpe2PS7jrsw67v96BaTp
	 Cin163z/vhtjKz8dD98s048E4pn2bzh+e6vYYNfR+o0Z/8BHB6AkWPjH9Frmuxk+cr1oA
	 6snPq7g35GVEkvn8G7BMMEsc2nlOhgwV0kT2zQ8Q7AY3yQySw1D/dcGglG/E4MybnvVTj
	 vbHXd57nOSOJ/lAHp51CjX1OCEQ1RkNPkXVR7whEhwwOhT5YOdT6Tn5PN8h5c/lV4c/GB
	 Gs7F/ZK1hDpFw7jCykHW7boIOkf6X8gOzVrJDXwmsogioUfYacy0IxUp1jEdkqgBoBw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dx0vyArY;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796092584;
	bh=aeSdpiMILwk6HDpMRETDxAItmWPxZCpNAn43GH+Yspk=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=oZGrOU6lC6AZlQCgOaJoh0VqUqB4/qMfBWDt6ilZ8ft6mPFdwBVxLC21LnqJUVs7S
	 MMZe0F6tgYddyRRjVcUpuA1nq157M1WJQf5GBFlMb1vsQ2/S1tV1JHgkix4R0Ty6v4
	 PdMCWLC1FwaFnNybsGdpYGIyaABtD5pq7KpOmMej5FtxyDdW2PiHWBp9QFHNMyDNw3
	 NTxScUWUC52ooCuRn/0epakN9ethSe7z2obMZK0z42Y43Du2JzxBC+LzmdnRsGLpnM
	 mEEjvtWn35LJHB1hMT7GcQWelYqMmkOK2+2rCG4qR29HSIoxQibN9XC5cnq4iuaXgM
	 fNP3BG2vJTwgA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C3EF180EFD;
	Tue,  1 Dec 2026 02:36:24 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E6FFC158
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:36:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CF6D780EFD
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:36:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id biDvbvzuDQo6 for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:36:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DA12080EBE
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c33"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c33; helo=mail-oo1-xc33.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=dx0vyArY
Received: from mail-oo1-xc33.google.com (mail-oo1-xc33.google.com
 [IPv6:2607:f8b0:4864:20::c33])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DA12080EBE
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:36:22 +0000 (UTC)
Received: by mail-oo1-xc33.google.com with SMTP id
 006d021491bc7-702dedeb70dso6505164eaf.1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:36:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796092581; x=1796697381; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=U9mxEXdKYuaGM61j/B0PQgjDXJmq71/4ZdEXe6MfPhU=;
 b=dx0vyArY5bKWg6Wsy8ZvD1FG8U4b2Ja0HzTPFQcvSPdoaurjq2JwgTWXA7os/iQYCq
 NwRAv3R7pyJFA/CusNed46BgUNH5sGrnDumehgF5t7X2Zn9WvsigS615dv2g5X5uWtHt
 MS7ROoyXguFPgikBy8TzACFV58jrBpCa3TYG8VyeVOylST3ZMDcpT+sE7hL2ngD/6SV8
 a0NoADU8sa2zm9FbK2AG/P4QxcXjl26gB4fJLyvfWK30Y354NtWsF/lMdZ++i4ArDta5
 d5OfDld6TxAkRFm83ZB7UfaUai8IkG0AH5cWTWxGx+3Z8lDqJirm1dXqNq2VMV9eqd9i
 brWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796092581; x=1796697381;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U9mxEXdKYuaGM61j/B0PQgjDXJmq71/4ZdEXe6MfPhU=;
 b=cFixrLy46Txn6KgKx3D8IygOKrbOTgHokK+WIbkLI5Ml1MYOWkPm6tj0UXViiHU5zc
 QVforviNpiHELsM2eunymC60Pbzf3De/2X5ieJP40GPgzVRXFX5TAd9S9DoV1CQt3Wop
 zb1WyYk5ad2WxeKE4wnLvh3D/6NBrEIaUoLPUNLgjnnBQCOklmHk3tW7wMBFv27A4yKI
 jYarEUAaGFrQHDetuV5Gpvib+e5bLSulL+p8BdwF1NaScSM5fwdMBwGYKrxrGjwQfFXe
 Z4gqtWM9N6Ia7jhV2+vRiehxO/nkuduTKnjQGYJKQiKe9P+Nxtw1f82CbmyzXUB21eme
 ubDA==
X-Gm-Message-State: APuU4Z8Ubn0oKlgUcCm8QJpnAFtLFLjpJvRMgxgzcomWQsPAhl5EZJa3
 mrB4q9v6CU/q5pUrI+XgEfngkbPFHkvhiHSo9oTiWaC8tMCsWvgeVqn7TE/cQCbfMec=
X-Gm-Gg: AZFdTZd8fUmQLSZdbjmsc7yF1l4FDoZLo25K/w10So324mLq22qCko82gHxz3agoQ2P
 fDIqv/K7gT3u8SYesDHeQ97YLgOr5ug4JFESsMEe29frDQ4lEM23dUVsq2br58/xa7nw6BmUZCX
 IayImaV5G24x7WtFMil5MXDUpo7pOEFz5UhhAkcSN02j15b7xmOFmRtVlp6Hqv/9Uc6supu4Emn
 +u4JyKMn5gKoAzLdjZNizB0Zwuahr+aI9he82xbd4s7aiH9VITMsBjyOLovnexmOKANeUOiJr7u
 Dv0K2++VezQKyKjMCKA/MQ992dvE4NIRKYoyG7z2PmQxmU/FnHG9S/4o+ez8VLV+7KYj2FzPrm3
 8oVuWggPGn7Dcjhvm8PS9fH01921vf5tA/i29BCmpr+7xAhgLsMr3V4GEZPN+IxRK65xKbWors5
 VpuwpXyxmdEd1NnObzqqNpxpZihVcJ14ywjwxyy4W5w5t+V4UVt0SMCuWi46sWxOxctZKU2D402
 3HigpjB2Kcz4jtewviobER2dUa8kK8Urkxk4ix5/ui9vGIt9OpgxyqxicComIvEb3HXxVTzAGMu
 Ilfjgf+fWlUusoGWhKiGZLESe9tt7WTCeinBRqUD2v/9nnEC384ebd37VfyUSV3VUHfTi5YCCu2
 ChtH8TkcND4qJd2kTzo8lEpBsGTi00cu3EPpQ9uUguvlBpzMdPa2q5qogSr16Rli5jpD7iZcwgp
 L4QgxGgcpnRomCkVwuAyhC8F6tdWqNpzKZ/Y/UE1IXxhsvmLIKIKHePHXuHodkcFrFQXMhfS11G
 KI5
X-Received: by 2002:a05:6820:4104:b0:71a:fcbf:2468 with SMTP id
 006d021491bc7-71bc242daf6mr2575890eaf.88.1796092581334; 
 Mon, 30 Nov 2026 18:36:21 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bbfc14667sm2152005eaf.5.2026.11.30.18.36.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:36:20 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 19:36:17 -0700
Message-ID: <20261201023618.1875364-1-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/2] package/python-botocore: bump to version
 1.44.15
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>,
 =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-botocore/python-botocore.hash | 4 ++--
 package/python-botocore/python-botocore.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-botocore/python-botocore.hash b/package/python-botocore/python-botocore.hash
index d20aa95557..1691b7853c 100644
--- a/package/python-botocore/python-botocore.hash
+++ b/package/python-botocore/python-botocore.hash
@@ -1,6 +1,6 @@
 # md5, sha256 from https://pypi.org/pypi/botocore/json
-md5  392d367ca819b236ef0a9b03d621234d  botocore-1.43.125.tar.gz
-sha256  e3ae5ebbfa8033015958a9cb16cef67a0592902ca8afb46ef06e8ae77475183f  botocore-1.43.125.tar.gz
+md5  c4dda7cdd507543336698a2087c583ca  botocore-1.44.15.tar.gz
+sha256  60a9b482f0a4ba662fb9f33fd5ace3e59ef3ae6046fd6020250837554e3dbafa  botocore-1.44.15.tar.gz
 # Locally computed sha256 checksums
 sha256  0d542e0c8804e39aa7f37eb00da5a762149dc682d7829451287e11b938e94594  LICENSE.txt
 sha256  cfc7749b96f63bd31c3c42b5c471bf756814053e847c10f3eb003417bc523d30  tests/unit/auth/aws4_testsuite/LICENSE
diff --git a/package/python-botocore/python-botocore.mk b/package/python-botocore/python-botocore.mk
index eff60f9a6c..6d6af6e6a5 100644
--- a/package/python-botocore/python-botocore.mk
+++ b/package/python-botocore/python-botocore.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_BOTOCORE_VERSION = 1.43.125
+PYTHON_BOTOCORE_VERSION = 1.44.15
 PYTHON_BOTOCORE_SOURCE = botocore-$(PYTHON_BOTOCORE_VERSION).tar.gz
-PYTHON_BOTOCORE_SITE = https://files.pythonhosted.org/packages/ad/57/6d638614c940c73a750b8a4203989b3edbde5ff7f83cd9031e65cb97d69b
+PYTHON_BOTOCORE_SITE = https://files.pythonhosted.org/packages/0f/3a/bdcfa24510e0928fd9cb154aadb85a113a80e3b66d537efe134ecf1e011e
 PYTHON_BOTOCORE_SETUP_TYPE = setuptools
 PYTHON_BOTOCORE_LICENSE = Apache-2.0
 PYTHON_BOTOCORE_LICENSE_FILES = LICENSE.txt tests/unit/auth/aws4_testsuite/LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
