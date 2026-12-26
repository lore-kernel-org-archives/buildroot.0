Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0370606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:45:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Rn4NrSPl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=aP8gaLoU
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id ACE4160653;
	Sat, 26 Dec 2026 15:45:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DwrhSutl392n; Sat, 26 Dec 2026 15:45:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E08E760649
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798299937;
	b=o+e38Y95wB/Td/0bJi4yKSqCew70ieVyuM92Kekprst48qgMTILhtyA9NwdkVTRC9XGK
	 7qKiZSg0YR8EKF84/cGgwAxiT1Y1M6AKp1GbhTXMPh565ylS29meJS3OinoFSwI0+iRsg
	 9ESnfdutMWgDRev2KPPC6XKl2OYprDP++KR1z9JzjlaE2z1+9nU840jk1/Jd/GfoU+fxC
	 DKFT1Y9c7QUTwuMhTxVUrEhepF1l/uZzU7yWC9oNzADpQCanYu7YM5PgyEw1Gm13r8WVr
	 ncMRcCFdam0hgHjMuuq5Sso98eLaK20eAVs/2y6mE+2A7AnNYAsc5+lfgTzwpiX3JVQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798299937;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=PzAjXGGrMYzuQdZMNPGxHW+JJzmB3lJqyivvki7npYY=;
	b=B3jF4H5XaTHR4GbneC8Y8Yak7CpFH8tnG+CLvGGa2wN05xcSktw1cuescnq42fYicSeQ
	 iTeUqjAWcdaHd1f9bnXXPWM9eUB4yUIkEuo5MdGm6rPyrrSobbvfpWVspw21qBVSR1WbR
	 IQeuYQKg+1sEiCulQ3FFDAz4eF4emQWlm8UrA2uwotNJTktfEAM0bSMmwOfvW5oST9+wn
	 5yS1jyPRxjs6QsvdCn8qSM6PfZTl3a2S5yRZ5fJ1eVctvpo5z1ofwTG3y2kNq6E2nWIRt
	 8jFvrV3dbUFZ+oBQwcKIc+QRFHN3vhXFupVgdIlGpYZC4LyIPw45zJc+VLOSAXN/8HQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=aP8gaLoU;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798299937;
	bh=PzAjXGGrMYzuQdZMNPGxHW+JJzmB3lJqyivvki7npYY=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Rn4NrSPlgi41wR2ABrhZjOAJIOKfQ8NH6NuE+8FWgHVvksqM2WJUitWVAqqixqYcY
	 bwuPIc17S1QNyn2emnLWUbfvLw8kUMG24T1P+OmQhygcXPZY344Q5l6ypc3grCMGmL
	 7T2ei368hP5PNCvcfNlSCqfprIhwg691aNhs1dD6RaW5RZoYRgBwpdx6WlzzZRf2Ly
	 Jzd1qDfYNhDdYgWdJldP4KB5vyCHvSDGc8Ar9KXZVzrtDJ5Qpjp9w/0xt1QyErSO70
	 r5l7sNLhUKOcgsLVQp5bWfEuyoTfU9MCmXn0yJNimq0Yk3FOOWlB9Q/yyiStmaa/am
	 SFLyBnXf6u4ug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E08E760649;
	Sat, 26 Dec 2026 15:45:36 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3892D22B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 366F960629
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TkispFIsLZmu for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:45:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 62DF660616
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=aP8gaLoU
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 62DF660616
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:32 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTxax8CuMct6mhTxbxIZvW; Sat, 26 Dec 2026 16:45:32 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798299932; bh=2DQ6Fv1Va+s9UBHpuwaxMNnDdWvwhCtUBs9YxurPWrU=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=aP8gaLoUBCTFvx7Oyi9slgRk+SSYwZc9NzQERBW2zR8HJo3DhQWaPGmJdsGaKvWag
 qi8gDMpc+NhzyM6LxXQTMKa+Iqo4TOuhIn0L721H+n9ewyxQnIOaZQhEecXvz+5Gz9
 Q+Vpny9w+yl8WA+G3b3ZnUnQZxvVry4WHP7weEX6YVwarUpsFEpGRCDAytKsbxWY6O
 cchSpkPwFqPTXUpaJwEubrDVWOSEPXUMzqsoZl0fq95SiRb3D6c7485yMSu7qPMFAg
 /wV2aSLhRjFdanqxXKnmqIn+tCuj2PLMXwvLNTY3DgBNrVKMXQa444xRC6k+1tV1zw
 dOrCg3LncCapA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: yegorslists@googlemail.com
Cc: buildroot@buildroot.org, bisson.gary@gmail.com
In-Reply-To: <20261116104924.2536496-1-yegorslists@googlemail.com>
References: <20261116104924.2536496-1-yegorslists@googlemail.com>
Date: Sat, 26 Dec 2026 16:45:31 +0100
Message-ID: <179829993198.3125045.9959631776985526469@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfDlzfdhLzKHyJNdyAmixKl5ISd9SznCwrUXCOrTXGTRCkmgGmPWDyz0SftULV5sBpKxUGy0OAHfk0D2TVo7+zpUnO2cPiqtjx9rXWieNb8upwqn8TRrz
 FZ4+Y4A7PDfb8xR4MqWYFs7X1XoBDFvTgP9MSIAMDVOUWWpvvtX1uCScWTYR3QpXlN15e0izIimszIT1Iy5QX61IhhX9Oq0QxsmqtMHw1ADFETEYNpAY2s1i
 EsBhl2SumeKJRjjDysTfHsM2bkShlOd0h08cU+XLTMaQ50T+JECTTzzUCJLqNe9JMeDJT3vuwSZWRVNkjwfbwQ==
Subject: Re: [Buildroot] [PATCH] package/mfgtools: remove package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgWWVnb3IsCgo+ICsJYm9vbCAiaG9zdCBtZmd0b29scyBoYXMgYmVlbiByZW1vdmVkIgoKT24g
Y3VycmVudCBtYXN0ZXIgSSdkIHB1dCBCUjJfUEFDS0FHRV9IT1NUX01GR1RPT0xTIHVuZGVyIOKA
nExlZ2FjeQpvcHRpb25zIHJlbW92ZWQgaW4gMjAyNy4wMuKAnS4gSSB0cmllZCB0aGF0IHdpdGgg
dGhlIG9sZCBvcHRpb24gc2V0IGFuZApnb3QgQlIyX0xFR0FDWT15LiBLZWVwaW5nIHRoZSBwb2lu
dGVyIHRvIGhvc3QtdXV1IGluIHRoZSBoZWxwIGlzIHVzZWZ1bApzaW5jZSB0aGUgY29tbWFuZCBs
aW5lIGNoYW5nZXMuCgpUaGFua3MsCkdpdWxpbwpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpidWlsZHJvb3QgbWFpbGluZyBsaXN0CmJ1aWxkcm9vdEBidWls
ZHJvb3Qub3JnCmh0dHBzOi8vbGlzdHMuYnVpbGRyb290Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2J1
aWxkcm9vdAo=
