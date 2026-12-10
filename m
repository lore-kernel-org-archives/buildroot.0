Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EBD0606A330
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Kd8tLmiF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ffh3QRpc
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 56C1340E18;
	Thu, 10 Dec 2026 22:39:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3r8_euiEGKNC; Thu, 10 Dec 2026 22:39:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 362EF40DFC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942371;
	b=fxcFPnIhN9K/8u/aBabgh0mT78/opEHqiim2eQshZVyO4miQsfnVct7+KAyMDoIGm9Vc
	 KY4cf18vacH00atIMIbBxbuRYU4Iy5w4FqWDuCRatUFHA1BYt/u99WWhIy545W90w2NW7
	 TXOnke6AlIcFJ8ZOERJylr7QgfD59HERXtgR2jtlAg+ub/D3PDUAy75scqjrtq7CAkBoh
	 Bv7ufO3Z2t9TYY1GIKM2UqK3VsVcz0ecgEKD06ZYEw8plht0u5BELPeyW1tmJHS3CtYqO
	 tFzSxV75jjAz+UDLCJhqtZreiCmDEiH578cLUA24xW9Ng7+gLPuEP9gJEN0q5CgsGbw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942371;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=WqzkPFwuvoClvqiyn8QD5we3PmtC5lMfNgEV1krzLus=;
	b=pUkZ8CovyqoI71YfjSAn/FXuJ+n4zvsvnmdbOlCv2TxrLAOkTwdDuLurpolg3YU5OUd0
	 6NARKvDTX4f9Pxu/BslZTNoUzFt03IfDrxeLso8GhDDW9FsJMwQLcQbydFP0S8bKSsg1a
	 rV2uMRT6I+Jmht665tdMdONTIshOmWstPKtLTC325jdqU5q5H+mQSofH5ayPE+hyN8Fnt
	 B4X2TqyugMapV2URx2xkCIT8W758g4iAR9sdodSxKuHJwtfaf2u7yDxLqmsu1b2hyg+Hi
	 N97o79ClpiAcAya62wGcioBnHngac3P1+Udufda/vDxjeD8C4YzPOI7D8UaeMzrPJaQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942371;
	bh=WqzkPFwuvoClvqiyn8QD5we3PmtC5lMfNgEV1krzLus=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=Kd8tLmiFD8TdzzFJnNVoD/9SC9rfFYnlEj2a9vRvn3ecb8jK390YidO9/IWem1HtW
	 KHsIwI4TCzPgUBQsOIleqMDG5Re/Nw3k/6mM7SN4QI3zALgVQ4rXe3RBwmKZbc7Zqk
	 rW09lsnDzu2adtJkhpkl09OlgYE8+qIca4fNyN/2x6pSHooFtuAl7fcYAOTBrKNzg0
	 zDDg3GGIu90EtAT3U3yZDusNOQO4PcBF/yNCoiBuRLdC1XIqPGNxV6SJfZkQQGpOU4
	 aJd/2oux+4lsr04k83Z+p8watIkoeTxmShSePg2d7skAeaA8T6UoCWiWs8co5h/MpV
	 /lwkPJ3wj3fwg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 362EF40DFC;
	Thu, 10 Dec 2026 22:39:31 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8B53F778
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7D7628204B
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XzK2qs6UyHIG for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:39:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 391968203C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32e; helo=mail-ot1-x32e.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ffh3QRpc
Received: from mail-ot1-x32e.google.com (mail-ot1-x32e.google.com
 [IPv6:2607:f8b0:4864:20::32e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 391968203C
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:23 +0000 (UTC)
Received: by mail-ot1-x32e.google.com with SMTP id
 46e09a7af769-8643d4fae53so180078a34.2
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:39:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942362; x=1797547162; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=nE4TleQr2eMMMRhnhywd04iskpjdVTw/25pFseBDNwg=;
 b=ffh3QRpcA3qOl1jw/1tKg/ukp3JyrQR6Df5rvsj/aeT8lePEsUErNjGaL2/gneofO8
 NMGl0lQF8Om5KuI42g0eAb6nMIRein8sjDkur6eRLpnJPlZbNBWlrHuMTdwudAycDL20
 o4QRV58SAJy84Bw/TBYtLpJ+HUiUi3YP/H8n6R5En0mCnijjymglOiiuI+u1gOC3iBPi
 na3SeZveuoFu/gve5B/HM5N0utlOGXErIJpV+7lSElmNInr04NNJKOMN92SstViv18IO
 +/fvyOxizWJgwMa3g4tvNhuyqeU15aXguHLpzIJme5XudxM50KYnOIQQkSGtowyVKiJn
 aqag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942362; x=1797547162;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nE4TleQr2eMMMRhnhywd04iskpjdVTw/25pFseBDNwg=;
 b=0KP+gEwAbYb12VGwLF6rA1kq2YnsipA/TfuP3wwrsi8w6QOAXSTSoN3Ii2JC/fzQde
 F3MSl0U2O9K1AKd39Q8W7mITW0+BlDus8Qkn894YbqhP9AuuGkHKbAFtiWgzvn5ijfAd
 Y0KssQxpqZbq5ZXliRDSJyrgqDlAEpW2+sCIoLrUZh/fz/gbGfVe66pe0N9lq6MlPK1X
 R47BqT1XF+rUlHZOJ6o4fahwPrTLHsE9t4q9cuF3vCafN8sJiyHgm2Pa+bPgcWzV696P
 rPNuXWbQgYGrpHumTWziq2OTNFKqb4oWGf2mZW2bILbfGbyA9sd29sbj0MPoUxIUm30G
 ku+A==
X-Gm-Message-State: APuU4Z8PUb2D7HlGiNVKiffKSHAtun7hE244ObXSvosjBPkdiCRAlQvl
 P6pXO4KWAKAQgLVuZ/AcAYK2HAf7vzm30SX0SQpNenKE4fdi6obW4cy6llMkHVEKeIs=
X-Gm-Gg: AZFdTZc0Mh2FcIVgaV/C6rg3asX1F1OFLEWm/KiW8nbInF+nGZrfNp4yWncx+qCXTAz
 c0GT04Oh5uDJjwecJIN0WgxBpMpTXyHpSa3ICwCN/2epdaZv1P1x3t+wfyVhFiODRCo6T70NVkH
 KbEg3Dqwmpmk45ZhhARP/lSYVif3i49ISoyHOC9gkXShvRqKZkDg0XHOJeVTKBcWqOC+dFYGA+K
 pgHUrKTwXQ8m5gXw04v9rRZt+TzAdTnB9H0G+KpY3gNIr80/vRbiKE5u4KU0DwRunSqRAEDWdkh
 rXPVOQlTeAsgwj6//Nhh7Vh9ke9DyG33zk7M34j4YiiytFD9MzjdmpK675lG3Cz2cilTmVZgBqW
 QkOObYq7dCq9mCsB1cgQq99LHSFZWnlaS+eFetZhIcpG0sCUx4Ir6WOdsdvyn3/UpuKIv/iyduC
 EW09HMWYBIvyQE1zogGifkMUuhu7RUaD4P8bYRGq8Col38Y40LTLQVeFYmtR/yWLVtGor5u0dZx
 DF8M9wvXQh8Ad70hsegnhMGky0C759+i6h6sZDJXOpSwDgYA9/p4FHL5iBBimOUQ/Wu5Ze4Q7fD
 8+8CKGPidp3tYw4Y+njRZaf3VamZrG0IxgTQHybSzNM4x042BAw59p/KE8QvYVGMqymVxbqFnCP
 XDRD8ZN/tGzJM7emQSJ9fnssIUhLka6QsrKo2ENlt9thYte2EQnQMohKlEMATqlWiTMXnpCONOQ
 fxDwO4K5jC+h31jNLdL29d/dtstzFhJh6fJ8lMrn2tLuZknI+9CijGSWyLHv46HgfIUNVdqb+JL
 np9C1XHOc1QVInNVrvTowLc
X-Received: by 2002:a05:6830:2705:b0:7fa:ab72:9e01 with SMTP id
 46e09a7af769-8645bf8b08fmr1120033a34.25.1796942362272; 
 Thu, 10 Dec 2026 14:39:22 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.39.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:39:22 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:41 -0700
Message-ID: <20261210223840.3536640-27-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-pyspnego: bump to version 0.13.0
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-pyspnego/python-pyspnego.hash | 4 ++--
 package/python-pyspnego/python-pyspnego.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-pyspnego/python-pyspnego.hash b/package/python-pyspnego/python-pyspnego.hash
index 59eefc5d28..a3ea4ab480 100644
--- a/package/python-pyspnego/python-pyspnego.hash
+++ b/package/python-pyspnego/python-pyspnego.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/pyspnego/json
-md5  119c0aed13eeeeba75debc0e1d54929e  pyspnego-0.12.4.tar.gz
-sha256  acb314d6ca5c9ce87994b1eebbe2d8b687e0d564f9d650b306afb4c8f9c2ffd5  pyspnego-0.12.4.tar.gz
+md5  7c608e6a19d323768871e61b15434c86  pyspnego-0.13.0.tar.gz
+sha256  3ceefba404f1e861d0bc5b1c4ab650a02d05c74fddcdc260d424eabf2e351ffa  pyspnego-0.13.0.tar.gz
 # Locally computed sha256 checksums
 sha256  286517c93031c343f809f64b38563a783614b762e1367242af6cdd4107335471  LICENSE
diff --git a/package/python-pyspnego/python-pyspnego.mk b/package/python-pyspnego/python-pyspnego.mk
index 3264eb26d9..ab53e1cd37 100644
--- a/package/python-pyspnego/python-pyspnego.mk
+++ b/package/python-pyspnego/python-pyspnego.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_PYSPNEGO_VERSION = 0.12.4
+PYTHON_PYSPNEGO_VERSION = 0.13.0
 PYTHON_PYSPNEGO_SOURCE = pyspnego-$(PYTHON_PYSPNEGO_VERSION).tar.gz
-PYTHON_PYSPNEGO_SITE = https://files.pythonhosted.org/packages/4b/58/d7c9cfdf1394a8b4d85ac488888814b28d26c4bd732191bd4169687cbfdd
+PYTHON_PYSPNEGO_SITE = https://files.pythonhosted.org/packages/3c/4c/c4ff977e02029edc19632674b83a0ca34309984a32cb105f3e85847e0dad
 PYTHON_PYSPNEGO_SETUP_TYPE = setuptools
 PYTHON_PYSPNEGO_LICENSE = MIT
 PYTHON_PYSPNEGO_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
