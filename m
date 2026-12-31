Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09F5E606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 19:28:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gP5cqadt
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CA32380BB5;
	Thu, 31 Dec 2026 19:28:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Lw1STW4c96Xw; Thu, 31 Dec 2026 19:28:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E363E80BB6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798745295;
	b=fPpQHcSPnxWF/zKdB/HP1GnGBUHgBW38qxVwxNbzBEENGxf6PdpKsL7xbGYrpGZotOJa
	 C32tVTfbAhdWwX0lTqV3K2UDjm/S6Klc3tg0Nu9C+UZlsF8sANsSy1S1xSOE+sztQ8J5F
	 JTWDZL+1oVjLR4O3QW336pqch3NlC8U67ZYQsjgqFUGNnA0ebVgJjae4mLuKdLZHOSCfy
	 I0+jv64qbT9ceWTYymAMkp2glSw8Xq+6WteuYfYx+3Sz0Dode0qXzj7WQ779H7BEl4K/H
	 H8eZ/sgYnTIFDsGSAxqTf3hlRMZFFroeTmllsPdDu+Ve3jpg5D91ElGpw/FhT3Vr80A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798745295;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=2t/d//VkIuXIynZ4dsnpVZkM6EzRE6FyEob0hg/fp3Y=;
	b=ZROYPx+x24paZqnUMMRYLf9xOA3X/9ZfcX/YqI+088zN7cOr0wVy2u7KMf+6AOOXiA0T
	 F+8E9HD/kFIALK9gfnr+3LGGqETmNGO0KZasmG17AnXaYL9+BfUg9Xo3H/zzmMqM3L+EN
	 cs6cdPXBhdlVUNsqdEZyYRsvQez75EFJhaLwKkjZJ3vY6yzEm524iI7tRgBM3dho/6rzu
	 urOt7pwLRgush6zcL31Yn/iDNpNSwhgzfQBChj6eGG71QqiKZDMhCUccb0ObnBp6qo3oE
	 s1Ln2RslVrLQ/v3jSxdRheRp07tnfFP3QXZ5gQy2Iwgl8xMTz6kyqXlyQ9n6NQhbTIA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798745295;
	bh=2t/d//VkIuXIynZ4dsnpVZkM6EzRE6FyEob0hg/fp3Y=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=gP5cqadtAmoNYvcWsedjMpmKRYAL7TMoXPU7gokh2ndWVtSQstyd5eh3DwCqFFxr0
	 aTSpZ7ppB2JGMvoXYCQg0JbHswyEHs8i5oly63MK50TRQJABEAUoSDN9nfD6kmF+C3
	 8WXnQmbrTdrQvenpbpBJ4mfrSi15muJUQi1koY2IWp0m8od/VlanpIQfFmPGBnwsrL
	 J+W6PZ6yf0JH7KRtxCAavplAK2KbSB4dd/fhLYrdVop+gGIU8rHt1CZ4yoGRsRDVAF
	 /nro1XPNAk1Nz7rWSqELAkjcRSDFrfXAZYoI4irezixu6Tkg0tBA7k0pp3Ge8xowcQ
	 /LIu/mu2zFs+Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E363E80BB6;
	Thu, 31 Dec 2026 19:28:14 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 75E7843
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 19:28:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5B3A9402B4
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 19:28:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 88XaQSgy04AN for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 19:28:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 714D54029F
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::631; helo=mail-ej1-x631.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x631.google.com (mail-ej1-x631.google.com
 [IPv6:2a00:1450:4864:20::631])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 714D54029F
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 19:28:10 +0000 (UTC)
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-c5235be7be9so942308866b.2
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 11:28:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798745289; x=1799350089;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=REidE25ZXnxwkOuFsZPXlqjlt1VbrDQ7nLb6gJNzbN4=;
 b=eapKcVTvmTFCVoFP9873ko9xYBTuEJTtmCrblEViL1b6lxEAw01lGZHtotFswwn4K8
 6mllqKqq35IPs6PJMbYTw+/F74npf3H07Fl9afYMAJ5MgfnC4xroOlU3ljuddcVCcO8P
 9TZpM4a6EljfglUS6bMuE4W84ISxa+xd31FuF7Og1VRDQU9Vi1HAliXoFuoW6a84TepB
 Y/ZxRPWS5DCn8t8/Op3Xcl2KsujUvyLXOgApg4LJf+KILG9CRG7Nfe34B/KB0ok1OC9h
 EK0j94t97yLsmhMWhBjRwnVoqpvMDbsL7B2rIFQ5jmR48KNeISFvycc+mIGZJMJhwxhq
 KGrQ==
X-Gm-Message-State: AB4q+uGejKIwrXVso4jmzoRSKkPd4F8UB3jVf7bvupAsWe/IyS4KXN/U
 DarakYifD2fWBRUjlYttrxu96OrNlAxGMyfU9yMxl8cyw9WE2d4Zf13Brw5zVg==
X-Gm-Gg: AZFdTZdhfvSZy3EbPyivdWydivpfhYGTQ3DRijKBnnFXPgwll8h2AlUU2cgx1B1A8/l
 o1zmzcv86nIPK8Hi+PRgmzWA+a8W44o5UOf1d1KmX+igkXMl+fHWD61gLb9gleYd/513YN3AtUC
 wW2aUfTAXdZdr4yLMXYbmdzNtxCQLld0E5wVVlFEKj9FaGEUorfAuw3RVp1gmr9CAFDf532TOGK
 191HubH3xAzwMjoNfWJCxZ9f7W556Mae/9TGrrlYvZwLs0XL3Gy9tugiaCsH/KYQlkmTQ2IlqP8
 vLMlqXU+6oPZQH6LA7BI0bhwoeTS+zDm7M93dGUTeVFDExG81FE2tZkiVGATr9mT3h/MUG14deT
 MqCsPkzTqSH61MseorT/jk7ORd5934WaL+TzpM1IfXzrT40Y5lx/RoYU9jJqriOz50VIT131nGM
 igMqeTdbq74b0EF8autWFGfilaKQ2zM0bHW+zct2vbkDgFSLo4iQ3LRt/wE+0Xxb8f10FAyolH3
 zKWCdisCbeC3Wi3xk3vxt5hgA9uVFRKSP5i1XzCzlVYByto1MtNkSu2baUBJdLGJI505LUWSIgT
 kMXe95DRjh1RBtdAXLe/pBHdK+boRi4Pha3vy5WmM+YCiCtFYOdhkRwnqsue2qN8uqaMAPC/arl
 LuuRZVxjIqkw78P9c87X8G1n8Mc3uDQ==
X-Received: by 2002:a17:907:b40c:b0:c50:4a70:b7f5 with SMTP id
 a640c23a62f3a-c59ea801c67mr1968478466b.17.1798745288688; 
 Thu, 31 Dec 2026 11:28:08 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5cb48fsm1107388766b.16.2026.12.31.11.28.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 11:28:07 -0800 (PST)
To: buildroot@buildroot.org
Date: Thu, 31 Dec 2026 20:28:07 +0100
Message-Id: <20261231192807.2747713-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <azZaeTkK_SKnzeT_@waldemar-brodkorb.de>
References: <azZaeTkK_SKnzeT_@waldemar-brodkorb.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v2] package/pkcs11-provider: new package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Yegor Yefremov via buildroot <buildroot@buildroot.org>
Reply-To: Yegor Yefremov <yegorslists@googlemail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Waldemar,

On Thu, Dec 31, 2026 at 2:37 PM Waldemar Brodkorb <wbx@openadk.org> wrote:
>
> An OpenSSL 3.x provider to access Hardware and Software Tokens using
> the PKCS#11 Cryptographic Token Interface.

Thanks for the respin. check-package is clean, libressl configs now
switch to OpenSSL, static configs drop the package, and on x86_64
(Bootlin glibc) with p11-kit it builds, picks up p11-kit and the
provider loads with the target's openssl.

Reviewed-by: Yegor Yefremov <yegorslists@googlemail.com>
Tested-by: Yegor Yefremov <yegorslists@googlemail.com>

Regards,
Yegor

(Drafted with Claude, reviewed and sent by me.)
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
