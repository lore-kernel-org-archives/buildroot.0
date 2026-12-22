Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A1F0606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:38:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BWFXcCiF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=G1IGXn4j
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 88E2860A68;
	Tue, 22 Dec 2026 18:38:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id j3Zgb1pGHcNY; Tue, 22 Dec 2026 18:38:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 60EEE60A8A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797964689;
	b=dg99yoHqJtnbfbaSogWKfPJVZuqR4zBMsLjfy8cf+7TM/tBeVuAV/9/qKApRHvunsRri
	 gd7Ht4xIYN7RNjWg7obxhT8Bs06eSuB9CR4/URV7EAacG3gkVP3fgg2l4qR+y3itNkABv
	 j3J56IVJBYqbd7fMESiA4BlitlCzDZm7VvyQrm0LEHuzibtwwJCzsz2qfu6X+8WajfkHZ
	 3kMVMdEtb7BLvalMpDdW7EJ+lGQdhnyUTGPWd5ARPHTM9bJNDua89uqXJxQvrsmYiLv9j
	 Cmls8MW/nsu66dVEQLPMZsJNOejMnARrQTUA3jzMxwQkgRYy5PK771s1W6CBfiaQLgA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797964689;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ICuHgge+ZeQEtCDSwUHGkgm0u2cNJqWhqb6BCfxjokM=;
	b=dW3tI6LSmOAZOQi8axeze+wDY4CgBZNd43YvR37uQuX7Lw2yLelLsqaP/kdzH0/dpu1R
	 jpmCmb0ntrca2vDqv5/t+N/JvISK3F8CR2Ea6+AOwDqVFHI1Lw/v6ji4FG56uRHrodMJ+
	 C36HHj0B8GAmxawViVYW09Zy9xg3Px21ocgme0hgIJ6q4i5xtSqLf+ETPwENWzkkFDN1O
	 /scmNf13S7fp6BKDMMtOQY7PjcuEiHhi8lun+AERrL1KFSmmAkS7z7VqyRaGyf21l2XQ/
	 9duTA8M20nnwa7TRX2dTuozNmKP1PdraLqDCT2xe4gh7ZREzA7HuZ7ewBcor3YEu3YQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=G1IGXn4j;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797964689;
	bh=ICuHgge+ZeQEtCDSwUHGkgm0u2cNJqWhqb6BCfxjokM=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BWFXcCiFFTZINylzdiBVXh3L9btLzBr1mtqIUuZx9mJTtq2y8LGhr43RxK1VrT18D
	 e/GDJ7NWtkrQ7bob7obDPNHfjU0ZP3cT+IKe4BQWnFL1MwlHIXh4iHYz6GoSpUdyb7
	 +psx45nQAGUB0A+t5zPzC4tcny5JhQGoR/8iL4bk5bU1CKKSOz2uP87dSIGQNpJgHx
	 hXxi0sctuVnYdEcf/WTumxKUpRx2D9nrjcXxSKo2XS5so1Yku1Buvm7OtfSTSHbGxi
	 HftMrIzL0QAWz/8LeIaQm46BUS8FR8X4Cf2jHvfwcJsFOd+CoBD/C/qL6WKye/Z2aD
	 KDCt1BzdAnd5A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 60EEE60A8A;
	Tue, 22 Dec 2026 18:38:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7A426352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6B18B60A45
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zk5fPtqEuXV0 for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:38:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C964460816
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=62.149.156.71
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.71;
 helo=smtpcmd0871.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=G1IGXn4j
Received: from smtpcmd0871.aruba.it (smtpcmd0871.aruba.it [62.149.156.71])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C964460816
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:04 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g4kMxAVEg83fQg4kMxTWp9; Tue, 22 Dec 2026 19:38:02 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797964682; bh=MfwByfbSXlPmjQyao8YIl36RXbeQeKAFumuESDz3kGg=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=G1IGXn4jAVZsBZFjbpNgdMgmVtnFw+LhdJjzbBn8FCtn7Q9AmlmbGi5D80NvU+Yaf
 BvV18u0C9xJVwJImMz5TQzf187rAgZSlY3DTERsOqlX7dOsacjlc8tpSoRCU4HL+PR
 DZCB5NK3y24VRWLE5AHsRA4bFXHQRA39MMWyI1u/mjHTP90LFE8zTQDvALm/JoqlZb
 7PjgxklXMG+SosbvwNxZRdr0lGZTM8+psqEnhP0OWAhsqQMJmxV/ketLnzFdsY29wv
 rgqwgOIc5Kdpz4F7zBaaoAzGxAZgTZUZvNbVckuGgu1b2vWUuIsMhoyiorBf4Ihsww
 Gq2urRuPX0cuQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: francois.perrad@gadz.org
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 19:38:02 +0100
Message-ID: <179796467159.2252777.15020631546850177485@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260108171928.669166-1-francois.perrad@gadz.org>
References: <20260108171928.669166-1-francois.perrad@gadz.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfK4JS90yYk918VckEoG/MZMOVO/qL6ra97dMOTrKJcfR5bXqCsCB5vulnxQP0So6urGPns3K5bfRhjIx23/ck3IOIUf7N+65U2YaFrATK9Ez9jzOuZ3Q
 8vryL1rOhz8JG/29MFot/DBoH/CM3RNq7nNk3VQtDBfKk/jv+fVZAjGq7kWpBdiTFyjYoHT+EwkpWoB5m18GMWx8oVZgFKVZPpFjqSh0qtBfMIR7bXPqO+ln
 Bi7ZVwAKq8dHBiRwGvzM8uqm3vXvo8VtIlkgoM0B5Lo=
Subject: Re: [Buildroot] [PATCH v2 1/3] package/janet: add host variant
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

Hi Francois,

> +$(eval $(host-meson-package))

I built host-janet 1.43.1 and used the resulting host/bin/janet to
bootstrap host-jpm 1.1.0 successfully. The target-only Meson settings
remain separate.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
