Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7184606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 08:56:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=B8nKdcly;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=iCmImLu3
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C2AEE40AFE;
	Wed, 23 Dec 2026 08:56:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KprcSDFczByq; Wed, 23 Dec 2026 08:56:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E1ABB40B54
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798016207;
	b=o1/MfIxBMxs4Vfttphoj3YnYmGCtGQGme3xIQ9mFRn+PaxkiWfp7jTIpApuXqo/16fyb
	 cQJ2J9J50hy57xQCqUa9fLq3kZI5/UItWRS+VurnFiehePMK2zIe7SjK5b0RV8Eshn7xq
	 A268wTjm9OlR9go4u9YVhnmj7/lPylmlMjD/Qan+uDeGXcM0p/vxgVdlz5FT5ugkyWjRZ
	 7Ysm5Zj6cadXF7mlOaiefJHZ42AtNz5viAkLOjfTI2yzivarcxsUydkLauiTcSHzD7dmP
	 EXc8wzsgctamdP/q0xBV7YjboFOoMrIUsqIgDKw68bH07dV5Xyv8+BdyOXpGH8pfwKg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016207;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=1SpmXbn7/rpPcvN6wdGsat1pf0jd9MYPc9SjZnXJS9E=;
	b=bhru+oMqaP8Vaci3HPmjm65AlRGjmYAH3NyRnE8ym7iQSxg7qHtoKag1QVeMJq8Fjnm6
	 DM3xAyGLXB9/RKeO8lutV9DaztdI5j99CKKM34+N6eAYK8ggsQ71jUY6gn6NymYJyHUp+
	 cnY+j1z27EhGLaruMzJnFXkQ6vI1ofB11CG2uejhLLwsswMo+ic/UyxfqdQRHMdmzbxaI
	 8U693v4aHkoM8khhHEdZdyT6B5zh5F3IPHIEXwxavJjjtWRjPEF02P9tylEKhnIrWBz3V
	 U4EBD/BYNq5Sv3FeGyiVsBibEtx94QSZsln1KyYDBmwTnagoINuoIv25c1aOGMjRuAw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798016207;
	bh=1SpmXbn7/rpPcvN6wdGsat1pf0jd9MYPc9SjZnXJS9E=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=B8nKdcly3TlrnGI9DidB1m4NHa4iP+h7dc3wOxA8U1ZOoyYJYOLZbwTKVNAYo78FJ
	 9RXFbNHDD2n98kRTYgP40iFgdmE0i8MNzvDv9ENqHZDzcfqmAIgb6N/HpBkKOs/UxA
	 8YkT2cT3caIgeBKcxTSFWK0fEO87DgMUKiPogZPGf2SW7I51o4GGDwWGs4tW0NGypp
	 695mbyFYTPBAb2I6nrUPgoCOeD/6m791B2P0kgpz1lUfcGmFp9ZqgiS2VAg4lEio7r
	 Y7ikHzZ5FCsiOyZHLC9ouNtIBlbNXmw6XAUyrPz2o8OFkyJ5cfSf0m/EcTdpUAzs4Y
	 flaJ3lpQRNSNA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E1ABB40B54;
	Wed, 23 Dec 2026 08:56:46 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id EDE1722B
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:56:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DFA1980A54
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:56:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Qq8U6NV4soel for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 08:56:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1A1C0809E7
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=iCmImLu3
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1A1C0809E7
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:56:41 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gI9Jx4Xcc6VShgI9Jxh8tm; Wed, 23 Dec 2026 09:56:41 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798016201; bh=PI/dYQ5Sj+rWgFmJOWtG9dxsx9dHTF+hzKNzN8XWv6Q=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=iCmImLu3mY+55eQBtGtRR8FUtFUh9UhaVD7NXBtjoDul2wSKiZ7qWMU9UQPSj0KZ3
 gYC/XPjLsUJDxwhFEEMvK7v6n++Hdsv1WOpGNQ8g+bv5yiK3wCi/jv9kiINPNi7tKs
 1zOIq6eNTarqr6oJBH+crloFKUIxonwJby/0f6LgqkRnPpfR6V3WX1ycosBJiSsYMJ
 6EXBM8wMhw8OtOhStz0CYju+xUmJwdlJ3ZrlCqk75aXz7vFysVicYd6f9kFSAkMz07
 lxhh+MMdqyqCY2O93wmxqfjkGmBuYhVwK19+AhYjRu6zH8Q5OSYDqChcfrb7xxUKTC
 wg2DheKrIzHGw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: j@j-ernberg.se
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 09:56:41 +0100
Message-ID: <179801602332.3730859.17838072936782140506@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260614155328.304282-5-j@j-ernberg.se>
References: <20260614155328.304282-1-j@j-ernberg.se>
 <20260614155328.304282-5-j@j-ernberg.se>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFA6CceO56A1Dq+Xskb0yoTCm8NQLLxJ5UllrWBJwuk4t6J8xuD2GQW9Uhhm6Xnig9qmrT0HeDt+LSBzC5Um/xs+4yHO6+5RipArj5zorxOms4d/OeML
 V0Xg813vB+76QqtkwdP7/nI7NwHP5yEPEsToVQ5az8BXf9Yatgj/pz24YqDdTWqQyKgN7xdqwhkYzS4qb7uIiICIZAKIJpU2zoZODIHFcuvgfMehUBKlRrVd
 gOppyKJ6naFWYF6hV/VoLg==
Subject: Re: [Buildroot] [PATCH v2 4/8] package/{skeleton-init-,
 }systemd: Install legacy.conf from the systemd package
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi John,

> +define SYSTEMD_INSTALL_CUSTOM_LEGACY_CONF_HOOK
> +	$(INSTALL) -m 0644 $(SYSTEMD_PKGDIR)/legacy.conf $(TARGET_DIR)/usr/lib/tmpfiles.d
> +endef

Moving this to a systemd post-install hook makes the override order
explicit. Could you keep the original install -D form with the full
destination $(TARGET_DIR)/usr/lib/tmpfiles.d/legacy.conf? I tried the
new command with usr/lib present and tmpfiles.d absent. It created a
regular file named tmpfiles.d. An explicit filename also documents which
file is being replaced.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
