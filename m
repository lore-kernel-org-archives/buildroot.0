Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4A4E606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 11:44:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=aK/QQaj2
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 843BE608BF;
	Thu, 10 Dec 2026 11:44:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6uLUb7ZT0kLs; Thu, 10 Dec 2026 11:44:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C80116085E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796903072;
	b=dTOveXRrxogXZtuvMXuPUn3AYQy0fDrvgDqCxkb8H34RxA54w2R/zOLQWX8I0SMVBhqY
	 Hy2tzho2tTG+IaE+6uuT2eLaa11gaUVkYfrtJrTlB9KuloAhf7tLhKZCeWyUrFwY+itNF
	 b1B7RC/G17BjOVlSxM0DwN4vosFGoWiz4c+g5NbM/JxuTCzHs/CA3v9/BcWtfKN0oaBY5
	 CgAJdnC3XTP3orVlyVpkRLmWbRU0cLfWhLA7Vxc6cOAzBxLg/YGD0NfnZMdlfc0ic75zr
	 XqF6MP17Yio0Im3qvkQKZ4azf/56O16FImRK9mq+ZjCITw0rFg6B5BeQG8Jq+sTXvBQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796903072;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=MCRKRo2z2lhC5RMX5cQb5NiXpeTqpPBP8F7kZMY4nZw=;
	b=cRllygbU5aeetYDpR1tz5ZruNFRDb1OtOK35FxWqWgpWriLGI/GfOqrgLw5PskPvCB0n
	 /xvKDLL4mIRDaHKoleRogL353Bvo2dHgdx+A3ZTRJcGPknXe2BYO8HtpbWcX6vcndCm+v
	 16CMGHGUwhEchzEWioz8AShvvfkn0km9z1aLUsy7YvizjHN58XSMb5zvG91IGgvcC12rE
	 8rlfrRryb6g1kMVENeXD/vO6KTnBt4vuEXXzN86pRD4VrSrrZdkMLEdaXPK9gHiyiHVkN
	 fkVzBAonBK7yovxMRjgSbTHhstfBVMfJTBc/ns+zw8MfD2gqwyyqWSBZh16TnD9GeRA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796903072;
	bh=MCRKRo2z2lhC5RMX5cQb5NiXpeTqpPBP8F7kZMY4nZw=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=aK/QQaj2x+O34wFlfyElhsA25OqUtBO0TGpEkfLNJT7TLzY82VkEJvNnmBzwH5r5m
	 aYEUsV4UgdxE2nm22zOkavSIqpJhAx8viMqRWnaWt6AstwS7FhB6tBmMAKbzROrG86
	 dtXAjhbQk41B1tIpAxKEORJ/Rlg8JV451hplG1NjwCYdEa7z/EgxMCqgEQZQJh5FZF
	 LpKvfovAzCCLhGeYMGY/ivGw4rjfk7lbpOr7uPS6PqQiY2ZrBIh58RY/dnxo0TdfmC
	 3WiXTpPqLbpG1/A2Y1JMoR4dXvw0RUg8GUMobwjoqC64yqlbYl4DSPALzLRLK70nmv
	 8k/nVdVXlnMsA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C80116085E;
	Thu, 10 Dec 2026 11:44:32 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 772E8111
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 11:44:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6918540AD1
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 11:44:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6nx6YjJb8aVK for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 11:44:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7EBC740AC5
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7EBC740AC5
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 11:44:29 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 0A81F2C856C0;
 Thu, 10 Dec 2026 12:44:27 +0100 (CET)
Message-ID: <9fba43d1-0c7f-4493-ad4f-720eb9064f44@bubu1.eu>
Date: Thu, 10 Dec 2026 12:44:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: =?UTF-8?Q?Mattias_Walstr=C3=B6m?= <lazzer@gmail.com>,
 buildroot@buildroot.org
Cc: Sergey Matyukevich <geomatsi@gmail.com>
References: <20261210112624.1397563-1-lazzer@gmail.com>
Content-Language: en-US
In-Reply-To: <20261210112624.1397563-1-lazzer@gmail.com>
Subject: Re: [Buildroot] [PATCH 0/2] hostapd,
 wpa_supplicant: security bump to 2.12.2
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTIvMTAvMjYgMTI6MjYsIE1hdHRpYXMgV2Fsc3Ryw7ZtIHdyb3RlOgo+IFVwc3RyZWFtIHJl
bGVhc2VkIDIuMTIuMSBhbmQgMi4xMi4yIGEgZmV3IGRheXMgYXBhcnQsIGJvdGggd2l0aAo+IHNl
Y3VyaXR5IGZpeGVzLiBObyBwYXRjaGVzIG9yIGNvbmZpZyBjaGFuZ2VzIHdlcmUgbmVlZGVkLgo+
IAo+IE1hdHRpYXMgV2Fsc3Ryw7ZtICgyKToKPiAgICBwYWNrYWdlL2hvc3RhcGQ6IHNlY3VyaXR5
IGJ1bXAgdG8gdmVyc2lvbiAyLjEyLjIKPiAgICBwYWNrYWdlL3dwYV9zdXBwbGljYW50OiBzZWN1
cml0eSBidW1wIHRvIHZlcnNpb24gMi4xMi4yCj4gCj4gICBwYWNrYWdlL2hvc3RhcGQvaG9zdGFw
ZC5oYXNoICAgICAgICAgICAgICAgfCAyICstCj4gICBwYWNrYWdlL2hvc3RhcGQvaG9zdGFwZC5t
ayAgICAgICAgICAgICAgICAgfCAyICstCj4gICBwYWNrYWdlL3dwYV9zdXBwbGljYW50L3dwYV9z
dXBwbGljYW50Lmhhc2ggfCAyICstCj4gICBwYWNrYWdlL3dwYV9zdXBwbGljYW50L3dwYV9zdXBw
bGljYW50Lm1rICAgfCAyICstCj4gICA0IGZpbGVzIGNoYW5nZWQsIDQgaW5zZXJ0aW9ucygrKSwg
NCBkZWxldGlvbnMoLSkKPiAKClNlcmllcyBhcHBsaWVkIHRvIG1hc3RlciwgdGhhbmtzIQpNYXJj
dXMKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KYnVpbGRy
b290IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVpbGRyb290Lm9yZwpodHRwczovL2xpc3RzLmJ1
aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9idWlsZHJvb3QK
