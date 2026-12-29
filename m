Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 108F5606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 22:12:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OAXf6wQN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D29FE40553;
	Tue, 29 Dec 2026 22:12:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k5vWxXXXbFnK; Tue, 29 Dec 2026 22:12:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org BEAAA40520
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798582329;
	b=jOVyQpbwurCxUxKdoNSmSYNdG4vjscUzZ9U8EhVrCJgo6H81djwE9GYRmVMVlbjOmJEa
	 XrRj6bMwRM5ruHrvmcOynPsioD8nOjZjsrGSbbmE5W/TKHRp0xbLMOiYku7E4P1++RdP/
	 8AmwyRcTyLmUTS9c0taKp7dcUB3eHHk0N9ZcUqPICfGvaPmhLs54c3wO8a3kD/VpJQLYz
	 t86q+qaXNrZ4nzghT7xnLnsAZlsJp85nFJf6hFaBuNLob3u3JWyWFr7Y/7JacHe44l37B
	 QE5yo10Txjxo+M+znS9SgMQAYYZ5+yHZfymaeqdDmOR+3WCqSr1U4wqkZh8Zd5WIDrQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798582329;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:X-Relaying-Domain:X-CFilter-Loop:Received:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:To:Cc:
	 References:Content-Language:Autocrypt:In-Reply-To:
	 X-DetectorID-Processed:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=qTvOIvD25yfJbgpinlYkDD1UE1RENKqQg+cuuQZyaSQ=;
	b=iWj6fIiO6rZDNwe446zw2s5ZMCJ2gCwCdlKzGEly+wZQFDCCynJZqfEKR5p+y8w9GG95
	 48W4pt2jIDmG8tlIhdgHg3gd33C7eN+/a7XZPQ+a5BPFQtqYfCpjyylJORYugjBBLrZQY
	 +K8lm+xpgcwFgorPzVGpfCWN8K+Kq+3ReQkP/Y2MhDKMDcSlgBhQ6R3q9TNnXuSZIP+sW
	 RlgYHlrvsHfRxledB/h0NHhAlbQmQEck1TdWN+XLj62DgBYW70kozMAeRXLL0sP+t+D/L
	 OI+X/dQYsNA0C4VB6Plws6giLmSqkOZKBohdEBivBTc574JVHd8ELCBQBIbkgDisJIQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798582329;
	bh=qTvOIvD25yfJbgpinlYkDD1UE1RENKqQg+cuuQZyaSQ=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=OAXf6wQNg6U9hQjo7JcL61KeeuPwvtPwFXM5gl/bUgzSZ2xme43GnN20Kcc3PA3Xa
	 yCApSsMNSe6rPFLBKiFl2tE4M8Vz6tamhsAzoFBFhRjEYbKhS6Jt6HbjU1HM6SBWri
	 DOyftuAAt5OTTieUIDkFXLqg3/4hVysV7ElEpknIGmLDG5nVxCeC7ZtmKDPLyWpIxB
	 A77xKE6crjDjS5+F81p9dT3KfwGA0r+y5zAmxUz0ZDSww2+Rhyv0K/o0qGwgOKmoTX
	 b5/9zma0a+6mxqC/71GkAo2Nf45GgGTW2zlmk++XMpQEqMHKVhGcqQetDEAHQeQEVn
	 FJKWqOxOhGGpA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BEAAA40520;
	Tue, 29 Dec 2026 22:12:09 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D33303E9
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:12:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B592540520
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:12:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i-swEVNk4HlL for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 22:12:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 929E540519
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::564; helo=mail-pg1-x564.google.com;
 envelope-from=florian.fainelli@broadcom.com; receiver=<UNKNOWN> 
Received: from mail-pg1-x564.google.com (mail-pg1-x564.google.com
 [IPv6:2607:f8b0:4864:20::564])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 929E540519
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:12:06 +0000 (UTC)
Received: by mail-pg1-x564.google.com with SMTP id
 41be03b00d2f7-cd62c570b5dso4573188a12.2
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:12:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798582325; x=1799187125;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=yy9un/OWdLk0OXVhviP9BIarZlYyZguq3Ft62qTs5D0=;
 b=fx6P3naDELq7f4sEahCwDhwBE0Od6Ba4b00JH57hrf88BAKvNHfcoJBdwI6PfLrq8t
 t4pRGC73/Ueuh3PlIymGCvN6igkR9z/6hnxpxERyndEx/SJIQSKxsqZ8c2Jj+B5bxXhO
 VKbWvcIqyfhEiKdsy7Oskl8fasY5pTdaSgmpXmDx27iFCaCupJLNuCJ7ZIVpez6NUCc1
 BMrvspwT2NYfZVOaB9qp1QXko7pPYGQnsKeC2QFloCI3nuGLfqQh0AsiYrWcAU10UQu0
 l3QF9mboIHwnLHR8OiiERdaCfXuf7JoXwXUbawnpe4QkOx/oRngdP4/cfvstnw4QalwC
 UUXw==
X-Gm-Message-State: AB4q+uHuuangMEnBaIN9wBd07hAZHs6t/HCDAP4nVlzUbheZ0GgVhOuz
 4Fwj7zhMpV0yuFzMEtWic8pSsmBwhfFIb7mdwUVVlf9SquH1//pca9gYX53xgc8Es7UYHn8P679
 kxcm+lI1qPlBTNlP/3Y1AOfMxD1i0Y+HgRZ4ERCe2pvl+VOW4JS4sqSpcUharrZBVANM1YpCDIB
 Sg92BQx/16AqWeALKIZzcYNQUzIIheIp02L2xYmYnarJRRNywj0HtDGstXZkDx8xk/LRFhr34iY
 ef3r88iS6Hf273AKg==
X-Gm-Gg: AZFdTZffQYqk4tvoDWNKvOZv/Nt2hSlT+PAhFyC9ZHBUxEabdpGZIcAqA2qNk4xCRu9
 MwLQ4UqcZk3JnMXB3AsP16Yh56k3UwPwCcpHBdmwrE67QfjexrBpcUUR/PeYZ3nO+FEFJaZqXUk
 FP8SgK+Lpi8TAIj8jyTgE6+LnjzPn7LluRXrNbTcXO+ssOYA9gKS7ym/IcY1B5T/ayjnOQI81Mb
 dMPMIuusiLMth7A970cLaD9C6XpeU14JnXHfizdxLJh9NiFAsZkY1SmrihWTRxEEQKH3SNWpHmp
 Sm0KLqOSTiQExzs5P3ZJwDnZrakkzk3aWZc3qvwkkDH+9CEPHTGmJMTfVPI1fFiaP9cESd7dTHb
 0EDhRnW4YxwVawzFhLWZyjOvZKz2gfxZsoeJIJf49kFVKvNa6k0nWTucbvpOXCQbpDiPUPCuXge
 O6TvGnDd3KGA3M7qcnmyGT7IQWJDQURz98RStjeMpTnnCt0mDu
X-Received: by 2002:a17:90b:4b0d:b0:3b1:3598:f881 with SMTP id
 98e67ed59e1d1-3bbbb7d2f78mr20712670a91.53.1798582325359; 
 Tue, 29 Dec 2026 14:12:05 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
 by smtp-relay.gmail.com with ESMTPS id
 98e67ed59e1d1-3bc91864d4asm3008646a91.4.2026.12.29.14.12.04
 for <buildroot@buildroot.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Tue, 29 Dec 2026 14:12:05 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-341eff9e381so8578741eec.1
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:12:04 -0800 (PST)
X-Received: by 2002:a05:7300:f692:b0:386:b0ea:327d with SMTP id
 5a478bee46e88-38b182d1f1amr40017539eec.5.1798582323761; 
 Tue, 29 Dec 2026 14:12:03 -0800 (PST)
X-Received: by 2002:a05:7300:f692:b0:386:b0ea:327d with SMTP id
 5a478bee46e88-38b182d1f1amr40017499eec.5.1798582323004; 
 Tue, 29 Dec 2026 14:12:03 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d075e9350sm61496500eec.23.2026.12.29.14.12.02
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 14:12:02 -0800 (PST)
Message-ID: <e4d76fc9-ea67-4d65-a807-535a03baa62f@broadcom.com>
Date: Tue, 29 Dec 2026 14:12:02 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
References: <20261028213744.511429-1-florian.fainelli@broadcom.com>
 <20261028213744.511429-6-florian.fainelli@broadcom.com>
 <179829396769.3112765.15912500271502966403@benettiengineering.com>
Content-Language: en-US
Autocrypt: addr=florian.fainelli@broadcom.com; keydata=
 xsBNBFPAG8ABCAC3EO02urEwipgbUNJ1r6oI2Vr/+uE389lSEShN2PmL3MVnzhViSAtrYxeT
 M0Txqn1tOWoIc4QUl6Ggqf5KP6FoRkCrgMMTnUAINsINYXK+3OLe7HjP10h2jDRX4Ajs4Ghs
 JrZOBru6rH0YrgAhr6O5gG7NE1jhly+EsOa2MpwOiXO4DE/YKZGuVe6Bh87WqmILs9KvnNrQ
 PcycQnYKTVpqE95d4M824M5cuRB6D1GrYovCsjA9uxo22kPdOoQRAu5gBBn3AdtALFyQj9DQ
 KQuc39/i/Kt6XLZ/RsBc6qLs+p+JnEuPJngTSfWvzGjpx0nkwCMi4yBb+xk7Hki4kEslABEB
 AAHNMEZsb3JpYW4gRmFpbmVsbGkgPGZsb3JpYW4uZmFpbmVsbGlAYnJvYWRjb20uY29tPsLB
 IQQQAQgAywUCZWl41AUJI+Jo+hcKAAG/SMv+fS3xUQWa0NryPuoRGjsA3SAUAAAAAAAWAAFr
 ZXktdXNhZ2UtbWFza0BwZ3AuY29tjDAUgAAAAAAgAAdwcmVmZXJyZWQtZW1haWwtZW5jb2Rp
 bmdAcGdwLmNvbXBncG1pbWUICwkIBwMCAQoFF4AAAAAZGGxkYXA6Ly9rZXlzLmJyb2FkY29t
 Lm5ldAUbAwAAAAMWAgEFHgEAAAAEFQgJChYhBNXZKpfnkVze1+R8aIExtcQpvGagAAoJEIEx
 tcQpvGagWPEH/2l0DNr9QkTwJUxOoP9wgHfmVhqc0ZlDsBFv91I3BbhGKI5UATbipKNqG13Z
 TsBrJHcrnCqnTRS+8n9/myOF0ng2A4YT0EJnayzHugXm+hrkO5O9UEPJ8a+0553VqyoFhHqA
 zjxj8fUu1px5cbb4R9G4UAySqyeLLeqnYLCKb4+GklGSBGsLMYvLmIDNYlkhMdnnzsSUAS61
 WJYW6jjnzMwuKJ0ZHv7xZvSHyhIsFRiYiEs44kiYjbUUMcXor/uLEuTIazGrE3MahuGdjpT2
 IOjoMiTsbMc0yfhHp6G/2E769oDXMVxCCbMVpA+LUtVIQEA+8Zr6mX0Yk4nDS7OiBlvOwE0E
 U8AbwQEIAKxr71oqe+0+MYCc7WafWEcpQHFUwvYLcdBoOnmJPxDwDRpvU5LhqSPvk/yJdh9k
 4xUDQu3rm1qIW2I9Puk5n/Jz/lZsqGw8T13DKyu8eMcvaA/irm9lX9El27DPHy/0qsxmxVmU
 pu9y9S+BmaMb2CM9IuyxMWEl9ruWFS2jAWh/R8CrdnL6+zLk60R7XGzmSJqF09vYNlJ6Bdbs
 MWDXkYWWP5Ub1ZJGNJQ4qT7g8IN0qXxzLQsmz6tbgLMEHYBGx80bBF8AkdThd6SLhreCN7Uh
 IR/5NXGqotAZao2xlDpJLuOMQtoH9WVNuuxQQZHVd8if+yp6yRJ5DAmIUt5CCPcAEQEAAcLB
 gQQYAQIBKwUCU8AbwgUbDAAAAMBdIAQZAQgABgUCU8AbwQAKCRCTYAaomC8PVQ0VCACWk3n+
 obFABEp5Rg6Qvspi9kWXcwCcfZV41OIYWhXMoc57ssjCand5noZi8bKg0bxw4qsg+9cNgZ3P
 N/DFWcNKcAT3Z2/4fTnJqdJS//YcEhlr8uGs+ZWFcqAPbteFCM4dGDRruo69IrHfyyQGx16s
 CcFlrN8vD066RKevFepb/ml7eYEdN5SRALyEdQMKeCSf3mectdoECEqdF/MWpfWIYQ1hEfdm
 C2Kztm+h3Nkt9ZQLqc3wsPJZmbD9T0c9Rphfypgw/SfTf2/CHoYVkKqwUIzI59itl5Lze+R5
 wDByhWHx2Ud2R7SudmT9XK1e0x7W7a5z11Q6vrzuED5nQvkhAAoJEIExtcQpvGagugcIAJd5
 EYe6KM6Y6RvI6TvHp+QgbU5dxvjqSiSvam0Ms3QrLidCtantcGT2Wz/2PlbZqkoJxMQc40rb
 fXa4xQSvJYj0GWpadrDJUvUu3LEsunDCxdWrmbmwGRKqZraV2oG7YEddmDqOe0Xm/NxeSobc
 MIlnaE6V0U8f5zNHB7Y46yJjjYT/Ds1TJo3pvwevDWPvv6rdBeV07D9s43frUS6xYd1uFxHC
 7dZYWJjZmyUf5evr1W1gCgwLXG0PEi9n3qmz1lelQ8lSocmvxBKtMbX/OKhAfuP/iIwnTsww
 95A2SaPiQZA51NywV8OFgsN0ITl2PlZ4Tp9hHERDe6nQCsNI/Us=
In-Reply-To: <179829396769.3112765.15912500271502966403@benettiengineering.com>
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Subject: Re: [Buildroot] [PATCH v2 05/23] boot/mxs-bootlets: needs (BAREBOX,
 LINUX, UBOOT)_BUILDDIR
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Florian Fainelli via buildroot <buildroot@buildroot.org>
Reply-To: Florian Fainelli <florian.fainelli@broadcom.com>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/26/2026 6:06 AM, Giulio Benetti wrote:
> Hi Florian,
> 
>> +	sed -i 's,[^ *]zImage.*;,\tzImage="$(LINUX_BUILDDIR)/arch/arm/boot/zImage";,' $(@D)/$(MXS_BOOTLETS_BOOTDESC)
> 
> On current master this is in MXS_BOOTLETS_SED_ZIMAGE. Please keep the
> suffix argument when resolving the conflict. I expanded the macro with
> .board and got arch/arm/boot/zImage.board with this path.
> 
>      $(LINUX_BUILDDIR)/arch/arm/boot/zImage$(1)
> 
> I haven't built a bootstream.

Yes, v3 is rebased on top of MXS_BOOTLETS_SED_ZIMAGE and keeps the 
suffix: $(LINUX_BUILDDIR)/arch/arm/boot/zImage$(1). With two appended 
DTBs, the expanded build commands are the same as on master.

Thanks!
-- 
Florian

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
