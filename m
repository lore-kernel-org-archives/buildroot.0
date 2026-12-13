Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16329606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 21:38:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jUMiuiv4
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E4942406BC;
	Sun, 13 Dec 2026 21:38:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PcQZ1rseSXZA; Sun, 13 Dec 2026 21:38:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2E5BB405CE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797197895;
	b=ASEsLTZPzvP2h0q1BvLCRDD+t2DIX7yA41wbLD3fDuTiyDfO3m+zdS19+TZ2mH3IEDxE
	 7Ga8aCKtksc2IrfUwpA7VfxrWy8e7W8bdMaGiCHrKMKjaX2/dtlhYqwi6i81VBD5XfGyP
	 mEIqw2zsMMCWT4VxKhKRA3eNS3lewDra0ZPnbr8akzVf65VTex9z1xYROVk40ds8TusZo
	 6iBjMnJ3vh+6A5KAVd10MxyFgveWglreUTTZR203HsFyW8E0jRXD3Ld7gXYCrSfR10uY5
	 Vp7kJqdn1P618Td53W/T6mvHlkQufN6DWt4jlCw0fnrL1LBtyVBwYAkX7YhqJ2M2cng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797197895;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=VcTN0nO7iNa1qDF8zqxI886eSyvu/2DrzubIoPdxj5U=;
	b=jcZxPz2DlsXYxcgfax6/4wsz51EtHv16Sye9CALrCgjoA4mTYU1VmDI3OEemWSrm4VT1
	 krqqultpCnyhuB8gADXg6QjHNEP6JNMp3xmM0NQ7B3bhBLYyPEFzsVoc77UZk9+OuDwpJ
	 Knaxe5+CTMyB+AK8D5dL8lavHDxlNC8Sa4LgyOT8vUOMkc6uL1EgNZm2k6DFDvYylYGsG
	 542PBUw55Ux4+TKbia870zwwf04vCugA3cUGB5DR+iqk2Vdi7+T6McbUkDKhNs0Mo7Lb4
	 OaJst603966mHn7g9ZAl8rW7itLCF1WhEq1WQe1Azk/JuO6/p8gufidd3J1Xm9LIZWQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797197895;
	bh=VcTN0nO7iNa1qDF8zqxI886eSyvu/2DrzubIoPdxj5U=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=jUMiuiv4lGCSqfoY7NkVvxW6yLNKS7O4h0slhrzZzD/1RVMe5blE0RosBasTz40ay
	 QwF0XjVtuN+DQXJZVYKxKNsHLerQDiGYszraOzaHBU0SxA3BmZMIE+hyPN8V5VdE0a
	 pFf7CaiDE6W4li1gsM4uH5/+ODVbkXKq+BHEhmcMkvVOBboIYWl0TMJF49VrUzb29b
	 VL/6DdsrSY93Lr3+3HBwcyf/lD6p7vHrJUNavScEvGcT/k/a9augLv3ji9HniQaZSg
	 k86PKBs6C5PF40A4JG+UiMkEp0vF4jBsInbJtd4cr0lbpuBpas5vY/uACUuUFFlcej
	 Wn2f/qLeDbz4A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2E5BB405CE;
	Sun, 13 Dec 2026 21:38:15 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id B7BDB25E
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:38:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 992D9405CE
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:38:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fu7huqtR62IP for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 21:38:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E5974405A5
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::13;
 helo=smtp4-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [IPv6:2a01:e0c:1:1599::13])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E5974405A5
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:38:12 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp4-g21.free.fr (Postfix) with ESMTPA id 33CB519F576;
 Sun, 13 Dec 2026 22:38:10 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 22:38:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:38:10 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261211171130.3630445-3-james.hilliard1@gmail.com>
References: <20261211171130.3630445-3-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <c39752f46f9e79e473b1b6b79035f80f@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-opcua-asyncio: bump to
 version 2.2.0
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/12/2026 18:11, James Hilliard wrote:
> Drop the typing-extensions runtime dependency; asyncua now uses the
> standard library typing module.
> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
