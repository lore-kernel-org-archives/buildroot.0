Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD2DE606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 23:00:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UM1NSCry;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=g3plLrJs
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 85C2140C70;
	Wed, 23 Dec 2026 23:00:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XEgFCvYo_gac; Wed, 23 Dec 2026 23:00:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org ADF3740CCA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066821;
	b=CMD4XXnRKmujBmb6asLwFVG7Nd5dQ2jAyVs/blwsB3mTBfdSvd9/y7D8M9tMzyp8E4ZK
	 X3wbfNn/Q5DYQss6b0OEFf+HMye0HTwzVyKykZb8dcuha5Y6zcsfu5/o0MKUK68tUuKBt
	 utluY8ijI6R3lPipra1TNr00GAO9BNZTfsmIaHfFkngNlV69CDMnDvaxBaSdynkK7xOE1
	 2X1MhnB2V26jOsnEJ1rVcj0X1SYc2c3ruCcY0kC8P5C9QxqRsOqHov8ihoqPzrcx4Ulel
	 fQ8BTpKSck18NvZGqwrX2J4LGn4JeRbDZ4W0ncIpbIx5eCvtqyziyIwp7DX2hYGI4qg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066821;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=FN8jS+DaMGDEaJ6rKTiOCVFeZmzGyvjzdZtYmJc944Y=;
	b=J0d69s+wLnw1oQfE0ANSkDpoE2iLmwqz7o6fQ++lfGNxRtkxfsM2avSPasygvBncLJF+
	 PSytXRJIDqvyUJNnjlxeBNJD1kbFWD6gM/d64iO8PQyNGy+TAtaCGDXiNjTzBfxw7Fpn3
	 /IPIYzngJazBaFwvk4OYYhvxbgVeA4Nc56yJckp13YG0WDH+1F7q0DpiGQnGcuWMYCfDS
	 aTAdAj3o8AgbkBxwv/RqdWy/4APYQ49NqtAbg9TeBo/hdgHCv5c/dK3FnBBQw9AHKagxc
	 xWn5l8zl5jq82GvPv1bFv3ov2NG7KOOIUbveAfzwXC4JD0U4G/dz0bsTjlZFay6BSCA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=g3plLrJs;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066821;
	bh=FN8jS+DaMGDEaJ6rKTiOCVFeZmzGyvjzdZtYmJc944Y=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UM1NSCryowf2UFM1l8Caqkiu7QYsEnwDno+Y0wi6jZZzmIqqx6nArZULTVDYejVX3
	 R4KxTiBQdHEz7IirYeZ0k82cXlZO3ubAtV7iB/nihqsP+ueaztXV0vDaQuYecwR2gY
	 X8DKNG6jiea5Fi3hZm7eWbSbMjjg94N2yWX/yr7cQFCaKIQq9SECFploKdBHWOog2O
	 TLJjeXfRYsL7uvMgW4S47EpnfdrPxTar+gECrqH+QePOu9q3ZldzSsfGJheEklvVwk
	 2glj6/zDNSn9oRYA6QjvBwsdtVhhVWGDpLP3QZjUDK/TxsOuUmxob7j/9lY0nPBZ/r
	 wguL+OLA9y2Cw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id ADF3740CCA;
	Wed, 23 Dec 2026 23:00:21 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4CB706C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:00:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3220B40C38
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:00:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K-StY_IPH5kB for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 23:00:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4A91B40BEF
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.162
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.162;
 helo=smtpcmd14162.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=g3plLrJs
Received: from smtpcmd14162.aruba.it (smtpcmd14162.aruba.it [62.149.156.162])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4A91B40BEF
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:00:18 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVJhxSiXWFSE1gVJhxPx61; Thu, 24 Dec 2026 00:00:18 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066818; bh=TbJbJjxhGhBG7e6ltUVkg9Ae29L+oRPVw/iX3ISGTxA=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=g3plLrJs1+uX/0vMQ5XbBFNxFdV67thHzRxA6Xz/FEY0SlXC7Iz1GI45l3pZgPdYd
 SDZ/Z+QUkrMfPjp6OLp5Z1NkX76bxSUYLDLfEKAG9q70yDQcAdvGr/wrpxuE4V5PeS
 fwPZNl+7KV5QnSyHQkfARW+LAF7w0c3vbxDao1PzLoURLxd2+rH0BXWmBO9I+deZFI
 3yl8YPJoKg37a7tOaAKQ7iO6GpRBLbyHK/lrE0yxiQFSW3XtfkrN4/vaeCCZUNmRcy
 hXe07r6wwNg3TQLfKQNL3yg16TccZi0eI9ouzVkNhuPz4it6QFFzFDXXAM/GAjFG4t
 qouProm03y/jg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Edgar Bonet <bonet@grenoble.cnrs.fr>
Cc: buildroot@buildroot.org
In-Reply-To: <cd0668be-ec08-4bd9-980c-5c1983132212@grenoble.cnrs.fr>
References: <af8e78be-f4ad-4543-a166-b2527c0e9c3a@grenoble.cnrs.fr>
 <cd0668be-ec08-4bd9-980c-5c1983132212@grenoble.cnrs.fr>
Message-ID: <179806681795.1224430.10407895137919225106@benettiengineering.com>
Date: Thu, 24 Dec 2026 00:00:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHuoxwaezLALEW+E/3fjFUyhRvEhzP4k6gmnjGz6U9JM7lkleyAyM7g0ktoke7NrB1AhKU9xbMiiD6MIOsvbyse/2rzRb3VjKMLhJOK1QCjlWBNVllko
 uvU+jjg+2Fz1eOr0Vasm066tAWw3q+Ihw6L2kg2+jC0VrwAtp+nDsXTNUFVjklMcZ6GqOq2zP4SUZTEgWEidtF8CQ2HEf+0n3nEzTXG8FQ2CL2r1hPLdCksv
 Zs45O1GQCNyPfW+WVN6G2MFO03Je0oHbcCHFlHOJtgU=
Subject: Re: [Buildroot] [PATCH v2 4/4] support/kconfig: fix compiler
 warning in nconf.c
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Edgar,

> +	char tmp_str[512];

Two strings of up to 255 bytes plus the terminator fit in this buffer. I
kept the current util.c fix when rebasing the series and built nconf
using support/kconfig/Makefile.br in the reference container. The build
completed successfully.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
