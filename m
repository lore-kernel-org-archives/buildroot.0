Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62213606A31F
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 18:03:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=n4z8+5mK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Sa+2lprb
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EEC8240A2E;
	Sat,  5 Dec 2026 18:03:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e23JGZ-lavFg; Sat,  5 Dec 2026 18:03:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9A70C40A34
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796493785;
	b=KRnH1nWvN4z/fxn7TgNKXs54kDR9ULC+SKaP8ndrcd073wgTSPw/1Aj/SE9q9HeqllnT
	 UkChyX7GpUQepK+FWp+pO8eAXdqm+7zgvpuTnqyRTducnrC7DR4xngdjxiLA06JDK2O1/
	 J0MW2XjGt/ZtNoeoLCLaiMNQH5ypUd9DQPI3YGhMlusbK4vLp0egWHGyysa+FzRsOeqiU
	 KtzKJL+jXmBMKbIi7Ccj8ZNXmxyIbUxHKEwTGE2+VVv84N5lTuddtFuNGmIBlHBQzRXpY
	 TxXAy6+40kEyW3p9YU2CuJVqjQEI6f9lloiZKELQvpWW/qYsDwgsVjfzf02QlTV1jBw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796493785;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=txQYAykzHzPEBoJDe+FF5X5A/LtOOAIVu6oAS3oBDDg=;
	b=Ov5Qp1D8a8yS/c2K6J9Xa+cDbQhReWoJVmlMb7q+N1lmbO0EXt3HLUj6sjLoKbACMpOF
	 Bsqy4j80gxtLhwwzLqlk/IS8GurAmpWPPyQ000ILDrfgkWIifjW0u+ZjOPkxKJYgDGG84
	 vYwnKNTQ1DPFiU1ZInIP+XsF5M8JNTbgOC5Qk/B/08slK25TtOBfEa57YU6YYlQ8J/cIt
	 IwEf3P71+SwzBDY4Lg3BsOhEvCwOnDHCHGylX+JItKEiv3NHr6izVAM1ZvIS6Pjlf+UfF
	 CUhBmT8W6lIxLafC0OZJd3v8E1kCkf6vj0DmJ2doiDMQiy7cos3Rymiko3yA6w5Ar/A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796493785;
	bh=txQYAykzHzPEBoJDe+FF5X5A/LtOOAIVu6oAS3oBDDg=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=n4z8+5mKaOfZLl78hLivme9uOXd/raUMK+SUDNKhwtlBuD/m/tG0X8Q6cC9cmZ4dw
	 wPnylogrkSRaMqznF660D36+nfunHS4jOBlwmXdz4iO7yw7NZ12+JoYyymHy2HxUna
	 QO5/972h5QTzGKZvZlOY7RpPqVxdaA/CHJbmZtxDBo8LVb6Lj1BYu5fPfEf6H+am0S
	 Rwd00T1bc/ceVO0M4GOtK2FeEaAQ/r4SkZFNTF+eOgwsN0Vuf1CUjEtcK5US3TOcHG
	 CP1cD9wj2xy1sA5IOqQFE/zzJK0s6dq96RKNN989UH5FTBn5DeqLY4bhtgnbEETpTq
	 jZX3lXd/P1uwQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9A70C40A34;
	Sat,  5 Dec 2026 18:03:05 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id DA9632BD
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 18:02:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D84C9400AB
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 18:02:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZLHOoMbsy9bQ for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 18:02:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E8B9640052
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=62.149.156.42
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.42;
 helo=smtpcmd0642.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=Sa+2lprb
Received: from smtpcmd0642.aruba.it (smtpcmd0642.aruba.it [62.149.156.42])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E8B9640052
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 18:02:50 +0000 (UTC)
Received: from localhost.localdomain ([87.20.76.210])
 by Aruba SMTP with ESMTPSA
 id Zu5vxP1XJNNN9Zu5wxnSNm; Sat, 05 Dec 2026 19:02:48 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796493768; bh=rrecMVj0eKV9CTxz6ywiaoXkQIZx96vc9KgfktTkJJQ=;
 h=From:To:Subject:Date:MIME-Version;
 b=Sa+2lprb87odbrozJ9QWO94WIa419HkFQLvVRhXYUgXFJg/wAq4DZmW1mfHmbLai8
 HMWtFjaMSsT06soAIzx1LSrcQL/9twQIq05URs1E3W5LtZy7nsdwVSnHkAaKkmPtob
 kdUx7riFu7jEmnsPS6nG35YS4bkUg1kygl8P2MllttEvt8uYzB1LbGrNGFKpIfLmol
 qw5Zt004O9BF3ch/Ei3MAl88bpSt1zYu5eOVTvTf/agP4E1CG4M8Q12XpBbwkkostC
 2v60b82aWQl8i9iyv7SfjjQen8T1Y0g8vffehxZnbCVewp83NBK1hOpDQUtSPKrCwn
 uBQ4C/i5ZCCjA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Paul Elder <paul.elder@ideasonboard.com>
Date: Sat,  5 Dec 2026 19:02:36 +0100
Message-ID: <20261205180247.13158-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfLfWSPR8kmG7oEkJ1H79XmQU0jIxjej/APjFFzFV/XntrXzRDzNkKu2V7gx9IM6FaFZ7kN/lIte7YkFIuf064gVmuwGRnTPZAz4bB7OptDiJTapXjxot
 mYLl916SuD6d5gVzm38fFqckTTYHJLv+5Cdk66efNI8imGdfgmVB2TG+eHvFW0G3Nm+3xL1RDKbUcar1WjxEnRQ0o7PosIvUsxl+LvGjBcuisZVmgFratTQw
 OWCr9fQnsAGt8bgsK4c06dnXseNJp4hNEG+4/6nTU1G8MKV0/GHLNhsfPQEOygNOilIX9yfUIWg+jp25eJX0Ig==
Subject: [Buildroot] [PATCH 1/9] package/raw2rgbpnm: disable -Werror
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

raw2rgbpnm enables the werror meson option by default, which breaks the
build on 32-bit architectures where long and unsigned int have the same
size:

../raw2rgbpnm.c:173:36: error: comparison of integer expressions of different signedness: 'unsigned int' and 'long int' [-Werror=sign-compare]

Pass -Dwerror=false to fix the build failure.

Fixes:
https://autobuild.buildroot.org/results/800/8008fbc421bee58be3e180b118710be2c0fe1f3a/

Assisted-By: Claude Opus 5.5
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/raw2rgbpnm/raw2rgbpnm.mk | 1 +
 1 file changed, 1 insertion(+)

diff --git a/package/raw2rgbpnm/raw2rgbpnm.mk b/package/raw2rgbpnm/raw2rgbpnm.mk
index fc6d9064a0..0b5eee5210 100644
--- a/package/raw2rgbpnm/raw2rgbpnm.mk
+++ b/package/raw2rgbpnm/raw2rgbpnm.mk
@@ -10,5 +10,6 @@ RAW2RGBPNM_VERSION = f28b903ca63b4c221dc011df5edf1d51eea533d7
 
 RAW2RGBPNM_LICENSE = GPL-2.0-only
 RAW2RGBPNM_LICENSE_FILES = LICENSE
+RAW2RGBPNM_CONF_OPTS = -Dwerror=false
 
 $(eval $(meson-package))
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
