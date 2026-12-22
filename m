Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62B25606A68B
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 17:45:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Mx3Kbjyj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=f2dz+CAM
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 409B180E2A;
	Tue, 22 Dec 2026 17:45:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Rh0HKr-BWw0C; Tue, 22 Dec 2026 17:45:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6374780DF9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797961549;
	b=I+7NYH7leFYxwzJfRjtl9FCiGZUEAhLOGZUsGvFNeByf58dNuwu51xQGuzYVXzb+8xht
	 TYxvxlXHDm34k0rBio4DswzreK5lImiUMV+KH/tAgCXfNp+tXa6so0jSxoTnozbtl/91b
	 EUBUKS7WmAyLRasXKuK+PX1SDdhQZ0SCtCTOtZcwXUgDbrGehcxNv0TOB2NF+O1PHbdLU
	 r+NjHe4Tnjm0VWWBEgGv8Chn2STjVs7bgrKVH4g79DUmVAsUKikIH+21DWqb9Tvg8zmLh
	 3DnnmlzbkR/oZCZpC/cJoim9z9DE07Wu/VULng0Wlg2ZWu6j8oyDgGHsuDT3QV3/AFg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797961549;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=+K63BUpxDoOQMdTxpbWO1SQbXbMFtV9VOvDUTaxRrUo=;
	b=Uhr9CBsxgWucOcdXoopdDaz5EUVKIZprBdESu5TJvDkArkeXmE9vrn1DZq55EUugvOdK
	 jJK1XS7VaUmeyIDWuTao9UhilPRSFm68j8qrTxbYb/1yyvQmKevMR96ns5ochn0CIjjAA
	 ms4n+UL3GbRD7jPd2gNdoV62eclYEletT9ujQr5twvB7FST0yE1iBybQoUJbB8+kA1Ifn
	 fClNaT0Un8gxBGt9wNH4Yon/8motrEgzeySs1T7jOrKyA9eEuuScYymG79guhABUKZ7Vt
	 Ts9zGcxSqTHWKsS1VPn6TJ6/ANwVZdXVAY0ZsCJEIfrffve14JaZEtHRxavyNgl9EmA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797961549;
	bh=+K63BUpxDoOQMdTxpbWO1SQbXbMFtV9VOvDUTaxRrUo=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Mx3KbjyjR7lHCMpYzGjmaohIeZLX2HZ6oGlkz7iE6yb2e/tMiAs+fG/rkCbckE7t+
	 TYTlsbykazmWqN8ewf/Xy636MynwSLvWrfsm/ci6CIApJSWQS9tE29iQQjGW50qyOY
	 Wryr0jHMmcndivaQLYGd6pk6hLldLGwmj4oKRXr895O1wh5WBpYK67HUfN74G1oAZN
	 K16tGWyCAyl6NtEbjitBgJ63uAwVERFG43vgnXQdySJ0vhflpeNZFzsrbZRFaqkZch
	 az7fcKZ768zteA3taiJfjetXBHQzzSDWHySBNlzGZrap9Kre//TZIRQv0OllUlH9eQ
	 n1hxm8QZv3Yqg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6374780DF9;
	Tue, 22 Dec 2026 17:45:49 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9BE24105
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:45:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8D76640149
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:45:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E5vEJvPyMvZ6 for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 17:45:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8AA67400C8
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=f2dz+CAM
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8AA67400C8
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:45:46 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g3vmxQId5W4Wdg3vmxeFbu; Tue, 22 Dec 2026 18:45:46 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797961546; bh=cRxTwGLbe9Gg3XJFUdXScWt+iVNkiZDKJ0Ir1vF6pfM=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=f2dz+CAMyYTxb0H6uJ7uvYWBd7gjgdyqXMjBMBJd6byOqlPbdM9O7y8za5s1sE1s2
 /Ox7WcLLhfjG5zJaGAL6zdlrTJEqruKu1LJlEn6hK5hTquFp2Fk3tkVoupqVZbJh83
 rn+JpM43xfhGD2D5NyiLUziCTwe4Xuh9EajM8I6mqRpy+mVDtm7gcuOb0pTWtLbila
 40phb+khwMEUoyWQdyshzcWXfyKnCmWuOWgPW3xiJcHKssV6SPU//bzlLJXwqBtjYf
 +YIgjC8DsyNWs3CiZl7lAvKdL1uiugLsPrnGxoCQOjqXEneTXLbWSItpgFO17zQu33
 gG52mcv2+Xvig==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Tue, 22 Dec 2026 18:45:45 +0100
Message-ID: <179796149641.934420.2185285496461843041@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261026230555.3488077-1-yegorslists@googlemail.com>
References: <20261026230555.3488077-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPKdZFFJoFNCCmFcc5xtAVN3n7LHNd9Vu9uhB4ktSg2FQw28ASlTbbS9RuqgUsQmUmyJ2E62VtgbItlvh3DfEJhFAzJi1WlkfpzJx1QB1z4hThzZ97Hq
 E7ycm93jIyqUJRFhz+OINsf+xNDrzQGqCYwSqDforaJdfqimwOiombTAqVmnob0teO8S8n/tp4H0MM8H6YMvPpLAIXO/Z0nO1eZfUHfx1KWy6tcliDPdy27D
 EeNSSFw4mLOhzMACzG+So9+57YJX+osWpZqkYpAwAOoXJwK4Cgiv97Ip+MwlZfik26cnFZhanGDd+FzCw2WDHA==
Subject: Re: [Buildroot] [PATCH] package/xxhash: fix rebuild without
 MOREFLAGS on install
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
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yegor,

> MOREFLAGS=-DXXH_NO_INLINE_HINTS. The flags hash therefore differs,
> and everything is rebuilt during the install step, this time without
> XXH_NO_INLINE_HINTS. With BR2_OPTIMIZE_G, this brings back the build
> failure that XXH_NO_INLINE_HINTS was added for:

I tested xxhash 0.8.4 with Bootlin x86-64 musl. At -O2 I saw staging
installation build another set of cached objects on master. With
BR2_OPTIMIZE_G=y the staging rebuild failed in XXH3_scrambleAcc_sse2
with the always_inline error.

> +XXHASH_MAKE_OPTS = PREFIX=/usr MOREFLAGS=-DXXH_NO_INLINE_HINTS

With your patch both configurations passed. The staging and target
install steps reuse the objects from the build step.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
