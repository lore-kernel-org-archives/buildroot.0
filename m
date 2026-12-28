Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAD3C606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 10:33:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fSpHWonQ;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Yl1nNjwH
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 93984405A3;
	Mon, 28 Dec 2026 10:33:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o0CCDqH1eUkt; Mon, 28 Dec 2026 10:33:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0723A40441
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798454017;
	b=Hl9igMn8g5/XI0iEQhIxN0wXOJvrIvUtPercwgilL5VMprauJhqspkkQ7p3mDkOqP2Bm
	 pRPOz78foFmgOAQcbe784vJsHMKusyKqe1OvVRFLqyMwD4Y1N/VBQlB3c4h3hB5aajXRE
	 ahA0D3tKkY1B1DLTGxU/r3CkYrKlI8r0b6G7UqbffackEiwCJqpsh6ySN1frnuTiex45a
	 UNOdUiWapI+plg47E2PDvMiIVDSrer1udYMkjNt1l5qM+PBjtwiXhfIU9BcNGIxYhfG2m
	 fo7jDAOu3cR3EXl09CGoZbIoGLI4MKabMQBN+M2FR5/s8vAdZrQGaepYgAytWs5cOSA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798454017;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=MWg8YqWwoHy8oD7jKhfyt9wzkSirxd0EWERIiNZysHs=;
	b=OdLC9PnE4o/OttFSqINzTmc0PSwqpMTKqVs5Y/ljKsoZGoFI4nwA1HrksEO7bKHywenO
	 M/0mBSIb9kmaO+uy5djQn11lTB09Risi0JQGRkXMXizc9p3PnGCYQsBJoJD3zmBbMcXcb
	 9dDe9up2LIHLssbeTC6Jsw3gUbwMxCbOiT6wdOfk1+jKxCuXhkTqFQbg7jzWdeF9VFO/5
	 DAFNs0ME9wTfOEMDU591z/9qIBUoTL9xPJ5+NDHzvi6R9nElyHjXnhSbI5QmApSVh95Ot
	 JHeAix+fPi6p57t/BtpWU2j8oZsILDhKHaTsH9jABbNbWY9RIluSufkQY5mXbDOrxww==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Yl1nNjwH;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798454017;
	bh=MWg8YqWwoHy8oD7jKhfyt9wzkSirxd0EWERIiNZysHs=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=fSpHWonQca0bqvwh7I+9bsiCwCFx165OqmpMbev8fhB5xnEy09l+p7SxpPIfL9HD7
	 p7he4yWHK5iqcWKWzV92pfO5XHYbpVR9uUINAOIaOSZSETxuQypcfobsIayzyZQjy7
	 87Q321hvm2VFXpCjCrrATJekpV1JmsMy8mU7cOnJ+qfTviJZikxI7AxW5Z9RlTOpwX
	 KkYnLnvwlFJXSA0KWHrAyHUPtp9/gcHhqkETkqMs/Y8Gx5DmSMoaIiZv622Fj07G+e
	 rEgLVs6mOniiG2wY4lPkN1C/N8OH5vZaw0lTF3o9MpPk2GKmeMNymyIWedIlnNQZRY
	 mn4EjYvWF0oFA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0723A40441;
	Mon, 28 Dec 2026 10:33:37 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 620F543
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 10:33:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 531CE40441
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 10:33:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yKWuv1IsJ5Yy for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 10:33:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0429B40435
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::436"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::436; helo=mail-wr1-x436.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=Yl1nNjwH
Received: from mail-wr1-x436.google.com (mail-wr1-x436.google.com
 [IPv6:2a00:1450:4864:20::436])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0429B40435
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 10:33:34 +0000 (UTC)
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-4f156d4b91cso1468132f8f.3
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 02:33:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798454012; x=1799058812;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=v67lnQj3QAPDZ6fqLoA8VEARIRQ+RE5ZpPTtfBg4T8w=;
 b=Yl1nNjwHWWMDTIc02b3V/uJpCJ2ChljksGuf7su9lI24Rwy6jEQnpT/jhXElNz2H4E
 r8adJMhNdtVqH002DIA8Sm8vpzoLmhnsiCUw/ZSBydJNtRQ26ABv/qWtpKtQKtOROUNa
 efzIzSpy31zhT7HFQjuHhTqra94dDc1sqzbWk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798454012; x=1799058812;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=v67lnQj3QAPDZ6fqLoA8VEARIRQ+RE5ZpPTtfBg4T8w=;
 b=qFYGmeR/yoh5jv2LkwhjfU+/TEvCZEA0BMF5Sdzz1QoMnXDz25kqaJaDdH/Jwnvm58
 RPjedVaYokuTsa0p20dRMyDbLzP7mqbngTUr3gvqRpTFBjSx5eizSmlzhlwdxgdS8h61
 ZTYGoHIj41IkDGwPj+rs+vVa3U1jzJQMr7a7Pu7viPD9sZNG491CScF2rRb9sZQHe58N
 ZkFRrZsNZzeSXvog0oIUwrNgSUytlz2bSzbCJTk9DOwhGRm7CHjR8Hj8sJMrtxqk+Yfr
 7n1011X6hpKn7h40hppAQ29Doawu3fwAfQGoLxfKYgTWZsSsRgYKy8TARhpXv/Z3aSry
 +bSg==
X-Gm-Message-State: AB4q+uFH16IK/C8BpLHmDMBG4BSRy+4ChI7nNPR5GfaMHyegloP+G3J7
 gLK2/59uSz3TIILi4u+xFgCrqmM1jhXZkINBfgN9CjQBHsbLw54B0UQDTENbyK0oYOWJhazKJQ2
 PsIMuubM=
X-Gm-Gg: AZFdTZeO2phVmyhQCz0JnVLAZg7KQEA+1XEUapJnNldlkFLdpgWaWnFdr8AclG0ROad
 78v0l6/vp8gmePENSJW9EdOwviR9tqnjhJORLRFrH1OoakROg65/s0Y290NWM8gib+n9GP1U2nW
 hPh8Kb/pdlz4rQB5y7smH0I8WohwNQWKtcbNwoD6XebSap77Gihbi7qOkCY2zAA6sH2oecdAbzj
 5T1dcqCvd1cDgEOIlN1bWQtnCz1QL+zddyOneOzNHUvyTc8nTJg7idNk2zKmqGyhGtaWwV833jc
 2Is11WWTfwMe/OVEAq6+CpOCfHy3TAn7ukGHBhwhVr0pdMmkXCGDQmbKoouDSpV+xF2I1ZDY22u
 mk7v9XGBpUikhxfUEeWIGXBvLFFU60t7CdVYcjYft+JoNHW+08sKfF/v1QdLI1W5fxX5hn3rSqf
 Fe0k8QGIQt1NCyA2zOWuFElhKbP1csKXCLcEc7BqSaFgTGR3oKgNLXXtVlvOcI+HPYrT3aDXpin
 OxvvQNF3ULSRKxo+EgR5GMBEWBpjhawy5psf7563/sWOySHY2Xfgb1D+c6GNRY6SU/QgoengQUp
 ftecI1ROBbi4KYQo+QaGG2eRDD75LUM306+5BTdGzfvzJtMkQaWJL/6WOj5fsbT0dDOtq/SY+El
 WJUoF9S5u8NDv7LrY2N5WsIvlHjnEXJCSZgU6jZVaQdkLh5ZYBIztfMyhp2cRcWHMmM9GwOxfMB
 qwIEhNqNhdX+xIo+PijZHlVUvjk/ZTmkVCDHhg5yJWB4br
X-Received: by 2002:a05:6000:2485:b0:4f1:4aaa:a361 with SMTP id
 ffacd0b85a97d-4f14aaaa515mr21594125f8f.7.1798454012586; 
 Mon, 28 Dec 2026 02:33:32 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1392ffdd5sm37557467f8f.51.2026.12.28.02.33.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 02:33:32 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 linux-amarula@amarulasolutions.com
Date: Mon, 28 Dec 2026 11:33:29 +0100
Message-ID: <20261228103329.3469663-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/1] package/armadillo: bump to version 15.8.1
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Release notes:
https://arma.sourceforge.net/docs.html#changelog

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---
 package/armadillo/armadillo.hash | 2 +-
 package/armadillo/armadillo.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/armadillo/armadillo.hash b/package/armadillo/armadillo.hash
index 0daea1f6a891..15faf490a8b1 100644
--- a/package/armadillo/armadillo.hash
+++ b/package/armadillo/armadillo.hash
@@ -1,4 +1,4 @@
 # Locally computed:
-sha256  84cba6695fa523a7bf9d46bd20d000c4d4f108fbdc15ba45c294d507f5def880  armadillo-15.8.0.tar.xz
+sha256  16f3248cb9c6479ee99e0e7e8e50a1b2f9597b1a0a7190861a7552b8516263a2  armadillo-15.8.1.tar.xz
 # License files, locally calculated
 sha256  3ddf9be5c28fe27dad143a5dc76eea25222ad1dd68934a047064e56ed2fa40c5  LICENSE.txt
diff --git a/package/armadillo/armadillo.mk b/package/armadillo/armadillo.mk
index fb787e33ca14..23b0fbd69bbb 100644
--- a/package/armadillo/armadillo.mk
+++ b/package/armadillo/armadillo.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-ARMADILLO_VERSION = 15.8.0
+ARMADILLO_VERSION = 15.8.1
 ARMADILLO_SOURCE = armadillo-$(ARMADILLO_VERSION).tar.xz
 ARMADILLO_SITE = https://downloads.sourceforge.net/project/arma
 ARMADILLO_INSTALL_STAGING = YES
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
