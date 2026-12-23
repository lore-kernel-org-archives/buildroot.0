Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 984A0606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:57:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ezWDWxMq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=gmFBTRbM
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 771A080BCE;
	Wed, 23 Dec 2026 22:57:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IRVzu98mrXKD; Wed, 23 Dec 2026 22:57:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7B9DC80E0F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066664;
	b=bK97czKRaWm1Vo7hPuKr+fCMSIk4NaSHYycX+ATNz/ZuxBJXmc5AXfUw6sHc1EYCaH8C
	 wjW83gEubJ28bbEnZZ3mnl8JaMPFJkkwI2j51IpNLawb8YCp13m6BEetOqk4ZWtMK6XnV
	 cQbx0veQymyJMBRkjg5rJYQ2mKaRENEqubtmcyzzbNAaN/5g3+nmIZKxwLITNK4OOBMjx
	 e+9ViLxihHvieha2IjJ4UtJLsFaG/3tBvluLQOcdHzcRiRdwx6Xn0IY4o/nDqA66tiVG2
	 V5/DAAvzEDo05Ubk+ghsa3KBBgVJQBxMUTHLTWDDeF/QL8j9hhw6rpNSc16vwlZNAdw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066664;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=5V7i35kZ4aYsWh6f+2rwrwQpRXC1OvQLeFI9jIa6oCo=;
	b=tKfp3YJZsULiXB2rsJabZ2QhfsCT8UNLECaBBt3Oy4f6XekL7jyWjqdsbFESCFTWqkmM
	 li343KXiJnPORcNPjoykiSdOBURODNrTNZWdwaE7wR5OssxolV/H5LZZipL8OnjTP52Hx
	 4IPrQ1Lb6OOGxeJ6t/Hiqp75VhvK7ZIGHolLTBLRR0XR2w/psbe9TetDiqQAJMfc7CETC
	 6Ijp5sgHAfTpaC2YfdValL6t39AHcepFF7eq0ccjeT5JaC+X+cduBvZGEP8icBVS5VGGz
	 y0orBVr2CAuGxeCe2TsrB+mfAaUgzhJPNqAVmMaIU39Y+sWsSp9HXnB/H8ZQ2m61/0g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066664;
	bh=5V7i35kZ4aYsWh6f+2rwrwQpRXC1OvQLeFI9jIa6oCo=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ezWDWxMqFB8qHK9aFdfwMhn0kOrf9mNgBGR8++Jp0Lml+R8MVkExJv2AB3PThbZOp
	 wPLe8hcp4dfCMcYd9ZOIKSveyovG+Ukp6Z0+SJORzQSmLhQyh6KQSGFqNnu+StBELJ
	 8eLM/XqAEzr5gQPC/kN1RVqtdK9KHTY7svDVzAlYN8O0jyQdnDDxkIhxJvgR0rdPt2
	 zGiwA7Zdjdl939JdlXDSgyoNKR4FvuwX4CUccF+6HG/QYfKUITvX4wREOWa9Ip2wPL
	 Qc7p9/TgIG4XV0wFkmimEh4eOtMrsNyfOKUgq2Qyfb76E44N1nV+z1yjusm0jr0EjM
	 SI+YByhQg6biw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7B9DC80E0F;
	Wed, 23 Dec 2026 22:57:44 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 89C2F6C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:57:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7B64B40BEF
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:57:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zmriqSnREaAF for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:57:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6819440BEC
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.161;
 helo=smtpcmd14161.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=gmFBTRbM
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6819440BEC
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:57:40 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVH8xShaXFSE1gVHAxPwXM; Wed, 23 Dec 2026 23:57:40 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066660; bh=v1EPmuquD0bHj0osIgCeEI1y8FD07naCXeIS/y8DrYY=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=gmFBTRbMsiWTf/aCBLmVV0S3mBXmiiDi5zOyoVJ9f5WI7HNnDx2HIzQ1afUTbh2oT
 YXCDOLQRKcD8yANHBKLgkhDTR8FyBON07k2LOlpLPK0W3PLqCkCZdQXysqTlgw97EK
 iYOxN4GJSGpB1R0jNu/UB33/6MKJhmGbZDNMEj60KTg+ARrk9HuEwUq0AX48GNOGsU
 ETPQoltaZ8FBvz+u6dYZwhuudCifKQa4lurvu0ecp4ZqEqsD1djtVnN6J1Znfgs89y
 YdW5HRWoXLt7KDv6xwOTEADUh7rlSfCj3EM9dM0D4zeqeEU9Qs8vAbIl8ocGUl5vU6
 lB53a4zucvOwg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: "Yann E. MORIN" <yann.morin.1998@free.fr>
Cc: buildroot@buildroot.org
In-Reply-To: <504eb60d090de873c306ea5df2d96aa85ab53258.1744229017.git.yann.morin.1998@free.fr>
References: <cover.1744229017.git.yann.morin.1998@free.fr>
 <504eb60d090de873c306ea5df2d96aa85ab53258.1744229017.git.yann.morin.1998@free.fr>
Message-ID: <179806666001.962175.9816050828692303837@benettiengineering.com>
Date: Wed, 23 Dec 2026 23:57:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKd4upnqPj1x8XRDBvXbFVZo/anfrX0nxOaATVVye51DHTfsP4iW2HpixYqRsOdqrDQ2xEQ0TY723IZlDU/UbwKH/HzDyLwinchXvZ+urGBw3TLjJYbL
 AUzDZB7lklM1mbzNMLTxLQW+E85A4VV+iCI/r3cfBkYEn+iH/kgRoKyvuFT9XrI+pGoot6ufaHzt6Vb8XHxDf0XaNJOiyXKcAZTGf4veAM0S5O8gZ+HIkqmq
 frCpxyTgktTlUZQ+kZzYHRtZ7wrERLwjYqn5J9AplPs=
Subject: Re: [Buildroot] [PATCH 21/29 v2] package/boost: use positive logic
 to enable libraries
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

Hi Yann,

> +HOST_BOOST_FLAGS += \
> +	--with-libraries=$(subst $(space),$(comma),$(strip $(HOST_BOOST_LIBS)))

With Thrift as the only consumer I get a bare --with-libraries= from
printvars. In Boost 1.83.0 bootstrap.sh iterates over that empty list
and adds no --with-* restrictions. Please handle the headers-only host
case explicitly, e.g. by including headers in the host list. This also
matters once the missing Config.in.host inclusion in 13/29 is fixed.

> +	@$(foreach disabled, $(filter-out $(BOOST_LIBS),$(BOOST_ALL_LIBS)), \
>  		! ls $(TARGET_DIR)/usr/lib/libboost_$(disabled)* 1>/dev/null 2>&1 || \

Please preserve the current special case for graph when rebasing the
check. The libboost_graph* glob also matches libboost_graph_parallel.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
