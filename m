Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01C2E606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:38:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=U2pm7PUp;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=mkn67ceU
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 979F260A9C;
	Tue, 22 Dec 2026 18:38:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iV8TU4UgINiN; Tue, 22 Dec 2026 18:38:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 33BC360A45
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797964688;
	b=q59BsvubXFLN9iFhWxKNxq6rq2QeooNhtvoR50Bc/fWZEY8lr3sa1492bHuf5o0pnDMn
	 uG6oxvdv6b2FrzyAeuQDkri6WP4XA53Z8/VlCl2HmunDv+sPts7YjfoHfB4yKELU8Je3E
	 Walku3sMf3t3u7wWBUXy0o5OI3sLpWUT9joly9ADQg8FtDqsaPNZw1RNvQQu9kAFW1ACY
	 JRtzyctEOWK32ixrkDBfEm8tZGVlByW57M9EKNyxTSBrn9VvPBxlmuIOoDA8X+VGI+Dho
	 JFchr6czw/jp907WRz4AV67SLtdgDvT8sB0ODPxfsO5qFkUgnmfpSRrqOD4js1VWQvQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797964688;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=3MJ50Bra80pBNMx2nO308yONyB9dQW9yZGvlyrHK63Q=;
	b=IoV3Gg4/ju2apAlPV/ZSkWGbYv95n/QA1Kyxxk0YpafTrFk40+tlJHMl8m3tJ1+Clwzp
	 w9YlORNEfXvsFln6JiAxf5dO8Cutn87xRVtDx4J+cqLIwyzZIQwHMw5z6fxPuSWNMbwtm
	 V/iA9wW38Jl7VKxPM6ST1uHqTKEQVErxjD/mDH1fHLxHbRHbsE7fmfOZ7c6+e9O71NtOC
	 YQXWkvkDLppm20n4qO9/1+AE1WHVpvp7rwYmLBZCYIKvgMoAwC1Q6wXzOQV9r9/82QQJY
	 +vshq9HZaH6h74NdKhUrD9ijI7BdXfz5nIznzODyL/8KuXvNnWooWuZb05UVEGNaHdQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797964688;
	bh=3MJ50Bra80pBNMx2nO308yONyB9dQW9yZGvlyrHK63Q=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=U2pm7PUp2x1peqeqiC2Gv08s4l8HPMjU1Z2oqAlICg+Jo6F9/v+lMdb5FdSw6COUv
	 bXgCUgb9nUflNgWV7O201j4RQJ18sZ1GZv2FZykaF5OiYOJ3ZiyN1uacYee+UcaPNj
	 emqECDqmwy4Govk7/c3N574RyVq5ZChvh0VxruNs+iiAB7dp7V5xNhXMpL3AhE6mVe
	 9GbdL4xOWl4+SaEB6oKh8hfbdTH28DV2QwCvo4htYv4uCMADn6uxF8HyRzXml669XW
	 +9vxGJRSzWar1b1+WjfiWeI0wSactnowdIAcundmE0V7TsWMuSuyIAPVoTUzXWJVA2
	 FSChoq+qVPbTg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 33BC360A45;
	Tue, 22 Dec 2026 18:38:08 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5831C352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 555E24062C
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AzPN8YTO8x0I for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:38:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C940440520
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=mkn67ceU
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C940440520
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:04 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g4kMxQgh4W4Wdg4kMxeSPO; Tue, 22 Dec 2026 19:38:02 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797964682; bh=x0PcGcEx7GGGMj7QoU18h6YnypZDSbvPj9sDEBKIOrc=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=mkn67ceUISlIslOYIyHo9yI5vL56npLQzQ47lYNuxSpMHlnFJiB0Vpdhyfr3NlVkU
 XAG58fpvnjP1pTuEJ5ZT/PVuDnYylp4llDWXlJqqhT4UGXkSRLM7NHxau+Pqz4jatv
 AJS7CnKfWJ+7RlMabtfzBZI7c4tiZrHJMCI9ua4JbQcySm75rQ8KCIjtDPgXBn7WlX
 64YaLSr16TlAY9V1X/5QNorcbNF9Qjzj8yHJiYrv7PC4kMOnJKSiPA57cgj/RFUkNi
 qEG2NFCdaI/n2xbKR3+HAFlfvoThv0PJ2hKYG4XaW5nJfd5faI2ddm6GxeRcqk0095
 HJaBqJruoD+BQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: christian@klarinett.li
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 19:38:02 +0100
Message-ID: <179796467159.2252777.11471221447398125507@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260108101034.280787-1-christian@klarinett.li>
References: <20260108101034.280787-1-christian@klarinett.li>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBREhZuV+lGPzavbTO6owtUAVU0VK7i2YdSZPAvks0sXpm6RjpWz23Re7XHgWNA/78u3X8tuFUrco9dc4MznRlpd6VTu787Xnmo/YrlQLNBCjXJzaarZ
 GniRIaIMhgoDSaTlQmxmYavztqAmTAuIewJarABrvUe/JvKD3EqV18gRnQXfsfR8KbL/Y3i/XE9VsLB2KID+N6vF5pSU5NIWgIYyxHDlHeK96hyrtlp8bUnL
 v68Y01NsAWBmdCWai86It0izTkjHJjEWIlqWpdVMdWA=
Subject: Re: [Buildroot] [PATCH v2] package/qt6/qt6connectivity: new package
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,TRACKER_ID,USER_AGENT_GIT
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Christian,

> +source "package/qt6/qt6connectivity/Config.in"

Could you rebase this entry after qt6coap? I had to move it there to
apply the patch on master.

> +sha256  4988e50112104d5ad85e5b3cef66036ca445f18c22cf375d3dac9dcca95e0a17  qtconnectivity-everywhere-src-6.9.1.tar.xz

qt6connectivity-source fails with "No hash found for
qtconnectivity-everywhere-src-6.12.1.tar.xz". The .mk file follows
QT6_VERSION, which is now 6.12.1.

I downloaded the 6.12.1 archive and checked it against the upstream
.sha256 file. Both give

e0319d2f365bc128b45b051ac9de54240279d26188256bb9b1e89d3a99f3be62

Could you update the hash and its source URL? I verified that all seven
license hashes still match.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
