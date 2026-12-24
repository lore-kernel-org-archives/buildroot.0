Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63FF3606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 23:24:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LFg1Ne2q;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=eypXkA45
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9F9CA60876;
	Thu, 24 Dec 2026 23:24:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E6TdMY-E-Vn7; Thu, 24 Dec 2026 23:24:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 9867960A42
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798154660;
	b=lSrJVKNJ8erivdIM0frl+HGb0uFT6DtpIExMSLTIfcqVVnG1V9BaA67rv/n8gJOizMkF
	 F0mBOpJom3X1tR4NFbE3kVJpZinn2mMRxqyCGOk5NVnyvxoVkpl3dnX+UePusnl+wgU2w
	 rGse//u2rNsPw4WYuql4XfZvgqqLHqDc+Sez3dDFTXW7NIE/9qojIJXP1+IcQsYdBKIOa
	 CT4hVhhMQaiGI3AxeRKcJHvqUtcuymnDrp2w4hkmA0OuJeF1ltaPEBmgp1z+w6ZT6uTyi
	 73dVpbyAOWFX1keQBE6A4CmaICAl32swWfBjrb4MbpeiI2dA64gLxr1X1B92csT7fCg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798154660;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=Q97vonsI1ms0848i+NpZPSsfy5KHP1KXwH2IO5dYUwc=;
	b=E0J6xZmi93UKFhkrwWm2fQMmR375udH4g/Decx727VIw6ESXREBQv+BJWvyyQOvod14l
	 03xPEgncbQrAh7AJ4FM3uF9OrhAppz3tyDugS7HDh6eSc7TpomPDmc0kxsNITziWSxxlT
	 R0ofAvaamvFr1LLeQIPRBOerda37Y8LECNyHVQhdBia+GQ3foaoCXwlmJLXazsZVjFscO
	 Nz73SR27FIo8eoGYmvU8C9Gi/5K6cm+et+TcrLyWBRvM3Tpjp+F6bjlr2LfczmJgoZBrV
	 wq9KTX262B8U4extamz+JB8A63VCQEnn8j18DwwLTgPAwW77G70Wy1LAx7iuEDYCYlw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798154660;
	bh=Q97vonsI1ms0848i+NpZPSsfy5KHP1KXwH2IO5dYUwc=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LFg1Ne2qs6n6GwtccJK4S9kxptaqSnqNU4t1uisAVsiIlIjFhEhEp3P6Qbn6ySmyb
	 DYeqWUvXTRMykExV6JVyMlXK0zHU5KkaeP6RKfpdCJY+m36kjA9gwWWLNT2kvl9M8Z
	 4K4aP24476p80W1KxFj+nXRHTnW4NgYvBFzjTPvmoRg5yl6GSepgaqRQkDjpHq0wjy
	 HNCtMBvPM2uZ/M7eZ1yPyjU53v2q33USuILMoUEjumPpS8fHXCkUHh//H7cg7VDDYO
	 QXASxG6II6hyVds8+zBVUIXkgtSsvgizGYpoML4n5j5pTRiy2yixTc5iFhMeuwJbwn
	 b6yrxfHYWUb3Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9867960A42;
	Thu, 24 Dec 2026 23:24:20 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5F85E389
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 23:24:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 50A9080DBC
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 23:24:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0vuwiMfn3BKS for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 23:24:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1ED2980C36
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.149
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.149;
 helo=smtpdh19-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=eypXkA45
Received: from smtpdh19-2.aruba.it (smtpdh19-2.aruba.it [62.149.155.149])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1ED2980C36
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 23:24:11 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gsALx0dWubYILgsALxbuwg; Fri, 25 Dec 2026 00:24:10 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798154650; bh=iRCMGEQXSjwmrbA4Yk1M6gJeyUeiLyQb2gbY70pT4fo=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=eypXkA45xufYJaGBGUZuWZYzBvCiKcafpK0CugbOY0jU694gtrT+FHC4OwgQtL3uL
 D4mcfDWcI78Ns1wOxAIeeMsZXnY3wroSnr22KtW1kTz3jbKfNtFeqvRopmom5+iXr0
 qbVPWHUL4yIF10ZoCk+JZCZlSMn3hnqtbhgM5uDK0mzWM1E+zCeCWNapTmp9/a1w5l
 mgphQWemcMw1RpoIRAknPeMWU0K/vzToeRpq2NFjCTlOFDef4gF49/p3Ty8PAmAxQk
 YWJNTkN+T22Xhl/VH5vWuE7rpvtug6bB5GmID6XdYSyW1e2N/g3ubhmQvw2Fe+UsSg
 +WIWGFdGQtSFw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: ~ysi-camerona <cameron.auser@yardi.com>
Cc: buildroot@buildroot.org
Date: Fri, 25 Dec 2026 00:24:05 +0100
Message-ID: <179815464567.3095649.2711953607366835501@benettiengineering.com>
In-Reply-To: <179812105364.3799525.11849112753363431878@benettiengineering.com>
References: <173351900956.17386.4143656986869554215-0@git.sr.ht>
 <179812105364.3799525.11849112753363431878@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfLzH4ZK5Ee7/8BBfxoczz1QsQ7wqxy1Kw1I6azmDiLeK+bEVbfVe6ejUWNbbjGG0EK6n2aFFANVgFDgj5Vdr1M6O8s0b2LFg+qTGZ6v62GbcKXnmOXLL
 Zr0C66EqtwO56o0qMOi8n77sZ/eO1YdLYc/y67ZagNjfG2MpHkhN6KcE3b/GSZ6IDk3BIFMPOPRjBc2nh2qJSgf55okPSD9coMyTt8RmnCI4c3jiCcCed67H
 n4/qUxiR6/IEsEonj02VlZWAhCC9gOfWkJjoq3le6Uc=
Subject: Re: [Buildroot] [PATCH buildroot] package/rpi-pinctrl: create
 package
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Cameron,

One more thing I missed: a new package needs an entry in the DEVELOPERS
file, so that you get mailed about patches and build failures for it.
Which name and address should we use for package/rpi-pinctrl/?

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
