Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 284F1606A333
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:54:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=k4bhlm5u;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=izi5UoJS
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 048AB80E9B;
	Tue, 22 Dec 2026 18:54:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pvfbvUJ_SeAw; Tue, 22 Dec 2026 18:54:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 38BC480E9C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797965674;
	b=krjUkR6OvUazdJHZQHsNZp4MXFl9LprAlXlwaUcpysQYCGey2IKDpF88oSMefKmSBDGk
	 Rk/atRRneBF4Vx2YGlPRlHIsy5lWraXoEri3pO+Fq5jiyNxssCEHBsUumD5WjJWm4GvDa
	 iPwq3AHfYrsH0i3T4MHaBipsAQCJeFQQvgQaUlB/qWP+f2Cup6RCYXQaPhL0DnXRFyCWs
	 7LpOjQBP7+h6Lgg8n1yuO5/wGoeGZe2dDgYLKhXbu6Dk2DIVVxXu8i8PrA3MDhDGoLwpE
	 1dhx39HFTJqVKGdox/DddHlRNTG2VaItWefno7d9JroetdgxfUmUkZlk5mxtMRd1Jcg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797965674;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=6xk2VusT7zaby6LnkzANewgEgnO+rNh5YtrEpJnnJhA=;
	b=i8CKPmpiqwzhpNGje8FuwFVdHYvf5bVBdA6+pfYNuisp+nxTadlZ6Wx6/W7UE53RiU/d
	 sPflm5odKuAtzH+GyYjWCLtsAYGgI9H1wSX3kRsIMtZFv+YtV/zSdlsMHVaxcydI7n1F5
	 Ib7Tgs5muFS+6iWMPSoTmPu2T1j5ASpgO2/cde9BDvG3xGzo+LkPWOcfOMP64qgX0Rfhc
	 TzF5JJtNk9zFY4tgmVJ3lRW2IWglY1o3qmobt9mlVfMNSNG2gOEwP7TkzfgJTYaFTOxL4
	 fm5o5itNruKkJdaBFdV0i0eUF5tHxQOvjFmgYepkQxlDowXTgV6MpEOywaG9slrV39w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797965674;
	bh=6xk2VusT7zaby6LnkzANewgEgnO+rNh5YtrEpJnnJhA=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=k4bhlm5uUxu9eVk76nr7YD8HZv2CWPgfRZx4Py4h+Ta3SkCx+NO0iAQJwIe8pZ3H2
	 z2znh9k4RNbpBAJuI4JRMPEpHIxYb2fJMXBDZehEV7/3C392ztiZ/lEuZcFgRx8Wjb
	 kunlkCqNpU+whPYZfzHfdX7snz9VyyRIJvyZOlgR/QA3dSlyMfeRx3M5BwVnMxYlSq
	 3moAiZpWIv/YV9rWZ9MlV6dQzTXRZqfqNI4IKBP1H2uTvip3reKEEwkce6C+mgiVsi
	 Ycj13Lu9JGrvYr1kphdNMitPL9ChyaJEWqAl/DdUkuuBy2yW9XisdPb12KOSDCT3P3
	 b+mk4KCMa45xA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 38BC480E9C;
	Tue, 22 Dec 2026 18:54:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0FD253B1
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0073760A93
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TrX0GcDoWpOF for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:54:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 21E6960A45
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=izi5UoJS
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 21E6960A45
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:30 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g50IxQnRwW4Wdg50IxeVrd; Tue, 22 Dec 2026 19:54:30 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797965670; bh=pgLZFGf66I9vQnmwGS6Ma1SUcUdX4UKHySZmgVS5azw=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=izi5UoJSJhECkktQD6rqacOspuxuw7r2f8ROuJkZAoWgsjEVIgmCoSHh/JLGzTQCp
 ixf0dlDoXy8oVC0sQlvmGMzdxMMH2hiaUnGn4IG3NQAO/b989r7H4foiK8Qytbloxk
 apyQ/2m/n/qcmXlpo8q7Qy79yhL86+XqJik6hXGCcgoCvxo8Cc5eMZOH9lSdzM7zj8
 LbyeBI4WvFeg91sgDqqoEovTyi/SFIh3ejw0guZsX5S76fZYNeCwzceKbu7gg4AyoF
 WqCxBVhJlctXB6z3vZPx9INPYuwFzD6fPPlIPWLdXLsKUz5YReG7x9zwuLbxLQxC5q
 JLicgppPmL+Rw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: kory.maincent@bootlin.com
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 19:54:30 +0100
Message-ID: <179796563126.3605261.17061648484090441503@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260219103651.753932-3-kory.maincent@bootlin.com>
References: <20260219103651.753932-1-kory.maincent@bootlin.com>
 <20260219103651.753932-3-kory.maincent@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfP/fwIX/vxkrF22bqnMc5MWqf00aBG9U4CHfJ7cyuG4T2XMzjtfUZB3qhWjSrDB/rC0BsIOe7dlY7Z3K2WUOYBP41icl59gbCYmc5pxHFQDV64r7IsS7
 jxRU1CpcNjMkXpUATRAhUNh0vSNWMFbJikdFDC033qr4JK3OSb6KkPGU04iHBJ4WaplLfKqpyKRKnCt8XIRX7+HGaC7n2nYBo6pFGHv7yO4R/d7eaMVs8R8A
 jqnNZEcjfGlGw/qFzEpMQeryg676SGjTPGyownoXYHQ=
Subject: Re: [Buildroot] [PATCH 2/2] boot/uboot: copy ELE firmware into
 build directory for binman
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Kory,

> +UBOOT_IMX_FW_FILES += *-ahab-container.img

Master already has 9b79b19bb0 ("boot/uboot: add support for
firmware-ele-imx"). BR2_TARGET_UBOOT_NEEDS_IMX_ELE_FIRMWARE adds the
dependency and copies the selected FIRMWARE_ELE_IMX_AHAB_CONTAINER_IMAGE
into the U-Boot directory. Does that cover your binman use case? If so,
I think we can mark this superseded.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
