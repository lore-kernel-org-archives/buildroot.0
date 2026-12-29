Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D06B4606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 22:09:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CNRqE0cz
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9FDEF606D3;
	Tue, 29 Dec 2026 22:09:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UciS3rbhJp1G; Tue, 29 Dec 2026 22:08:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 25362605DA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798582139;
	b=m5+ko/1PDfIvQfh0qL0zkn62vcLdf1QLKQ5v6fAXiQdlGSrCf3LVCjmS3jFHQGvWJGVz
	 NMn3Eu9+jH7nD35KbH+yMCjefkZJWL6eWPqmwtGwCXNgrOXGRNUmPCpNbBcQvPgBERAqM
	 FbbP+7UCO1pUXEOnPl9Vvm5TQvR1rxCSfzRCejdDX0+Tk6CI0V5P6T7+MfCu9Cw3+jtCq
	 eOkk2AUtG7wkXKqf5aNP0r7XiXM5cjAOQFJuMoi+7idRAwefuepYlKuWBw+7SbS4ZzGAa
	 RrTV1P/Tjtex+Qw4HQFsMwz0g0BL4alVGdxEsWMuhWlSUb3vhH1mcGaOiQ3/rku3EjA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798582139;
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
	bh=/vJ8Xaok+s+jFt69tscc9B8/aSdhIKsOKZ5gI3zPXDM=;
	b=c+x1B+dwt5lkriSV+3IivlLuhYxO7K/ss4JyOW8FJ7erJlmk7wqaVpMwuwVM03xF5AdT
	 SzcNkDVGAAktpzVoQF03K2n+Fs1cQbtHMtnzs+GhKQqkT0mRpGAzZ4FT7kuG9/qIMqW2+
	 0qhSw2J2uUS1VV/hOI1E1e19FM2HMP+Ha1TvHMwfWKdIVQVE64vNzkbH3o/+JDKk2DG4+
	 Ce7HryRfRQyq4P3+v6HVcLELKc1VipjF0XntXBozY8xenD5GYZlcWxUouS7SNF92CrwpW
	 2tReK/zmf0xqpvPzRParRyHNp90/ZJ93Nw10NoWIBQbx7vrzCWviOVfzMO420OKe4Qg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798582139;
	bh=/vJ8Xaok+s+jFt69tscc9B8/aSdhIKsOKZ5gI3zPXDM=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=CNRqE0czhAK06aedF8JMQFQtHlg7l3TGcnDjHzcu1RGWix9QPq+93ccxkY04/qgSZ
	 E6V46W9woVD0WRCt09DCgxAEU83NJ3PZ8ZAF55kRh583xh+Kb75DUeeWN3wRpRbHUP
	 hWxg9She2/sFeJOy8G30T2z9gYfKoQZDJoOSBxHQ6Wv3/7SwYS5bKwTA4k+B4sUFPY
	 agIUbDoiQvU/yEIA+Go87QyJMvwf6x2cgBnocfRgUKDe48x+F5ct7DMHbU28xQ2Qjx
	 33mnD7R3J+8iPDLmr0VDGCoc9cdThI8C8kRJfIl7cu1BDNN8Az6bvnyMnemvry5y1q
	 63qjuqa51Gw8Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 25362605DA;
	Tue, 29 Dec 2026 22:08:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A3BB043
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:08:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 89D3440127
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:08:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2sg7YoFX6I6u for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 22:08:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 8019F40087
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::562; helo=mail-pg1-x562.google.com;
 envelope-from=florian.fainelli@broadcom.com; receiver=<UNKNOWN> 
Received: from mail-pg1-x562.google.com (mail-pg1-x562.google.com
 [IPv6:2607:f8b0:4864:20::562])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8019F40087
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:08:55 +0000 (UTC)
Received: by mail-pg1-x562.google.com with SMTP id
 41be03b00d2f7-cd6028ff33fso3475061a12.0
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:08:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798582135; x=1799186935;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=xB8BKzkmWJnOgfv/kZ502YF5q1peDhnpNSPfAoSn5qY=;
 b=Gh8CVmjbK7xkGV9AuUlrRH/Z8xa4Ah/AeYRb/ivH/W2JmceHaGsLyfoTzi3bdGfJo/
 JGEg/5CfipF8PdIeUpV8Kx4D6+fYh3Hf2rdWClozVO2DY1GP6IPb9mmRE/JqX6P7IroM
 /OhF3ER9Y6F67Wjn7KypCq/AiLk+SVvqDmgtgjRfsPsCJL8WHQhiG9FIRa9wZdNDTNa2
 5f+XBpQvfsY36GyGjrI1hO+LF1eFCtAXDzs+RJFevZZrA2rSzyNfAzAdr3pdEKU+Xury
 9SF0+7KqpWzqNEFZ15BnqMsLYPGCN2FxTo0/9F8dHWtYDeMUOZrHMt5SUUiqrTXz9k8G
 7UDQ==
X-Gm-Message-State: AB4q+uEOeidEyew43zb550yERPWxMZHN4CNVZL29KAf/sDvhepSPB2P5
 ZVWSNG9h8hzyqyfIyHsw6LmdSEHrm1h3F/TNHuyktrlibUz6MwCNoTTkRV9XIog8aRlGg5VGqum
 Hfo8jhnhB87AMdkZc4o00J9yBQx0ztNwf4t+Eatp5HaO6NweQgzIyud6UOxuI8+efiaMf1Z0OOP
 3x0OZ1RbvqIF4qwPnj7avRATQls06Bw3Ev7EEZfFWqQf3utyRk/PzQfaMcDAG8nqw0bj+ijUoq/
 BM2klpmY1w8tJtwYQ==
X-Gm-Gg: AZFdTZeyWfljmr34IA9eADFgnCRA6y3wVXp0UuWalVRd3kOt6IJ6aKjvEfq4k248Kif
 SgtSDanKkgW32bhQv/Nl/NCYBFWE2RwPm41WeJIYgbXDhZw/DRS4/CqCiGSTO/QpFg+YYKjThiG
 e3brNEX1Z988PJbvYcZoSpinJRa9VArwlZ6H3fXJK00CUBoMaegr/jIzlidwXAcQ7A+pN1imKfB
 NXbAI3dR6CW04M0mD1l7bnR8K/1eWDed7t2DTHJlataquVTYmJ1pbbrxWgAgZLLONcLT0sOhQ/2
 XKy+SELI1CWI++jDn72qUmZPVGKIy0ne14Pv4jko4657Tf88P4zEMD0qgeuXfKQRA4/exENG/iY
 teXpOXC/05RK7jhapoN/RdWzqbFcJwQdr/J7isIqqE1iFZ0gDRi5TfnxmLZL1MuqbptUpjWfTd3
 bCrItgLMtmhU7mpmkAYjx1pHWZrYCpLxIwV6GKtzH9LMM6gMOhu4g=
X-Received: by 2002:a17:90b:55cb:b0:3b9:6981:a244 with SMTP id
 98e67ed59e1d1-3bbbbbcab1emr18243353a91.62.1798582135242; 
 Tue, 29 Dec 2026 14:08:55 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
 by smtp-relay.gmail.com with ESMTPS id
 98e67ed59e1d1-3b9c4275ddbsm11226649a91.2.2026.12.29.14.08.53
 for <buildroot@buildroot.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Tue, 29 Dec 2026 14:08:55 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-38acecf9349so3079114eec.0
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:08:53 -0800 (PST)
X-Received: by 2002:a05:701a:6990:20b0:1b6:21e8:bb7 with SMTP id
 a92af1059eb24-1c9b93e26f0mr24499694c88.26.1798582132423; 
 Tue, 29 Dec 2026 14:08:52 -0800 (PST)
X-Received: by 2002:a05:701a:6990:20b0:1b6:21e8:bb7 with SMTP id
 a92af1059eb24-1c9b93e26f0mr24499667c88.26.1798582131776; 
 Tue, 29 Dec 2026 14:08:51 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c16074af22sm93051436c88.14.2026.12.29.14.08.50
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 14:08:51 -0800 (PST)
Message-ID: <44825155-5bb6-404c-8009-30a7b1686124@broadcom.com>
Date: Tue, 29 Dec 2026 14:08:50 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
References: <20261028213744.511429-1-florian.fainelli@broadcom.com>
 <20261028213744.511429-5-florian.fainelli@broadcom.com>
 <179829396702.3112765.15265520369131149805@benettiengineering.com>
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
In-Reply-To: <179829396702.3112765.15265520369131149805@benettiengineering.com>
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Subject: Re: [Buildroot] [PATCH v2 04/23] boot/boot-wrapper-aarch64: needs
 LINUX_BUILDDIR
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
>> +	$(call AUTOCONF_AC_CHECK_FILE_VAL,$(LINUX_BUILDDIR)$(BOOT_WRAPPER_AARCH64_DTB))=yes \
> 
> BOOT_WRAPPER_AARCH64_DTB already includes the kernel directory. With
> vendor/board.dts I got the entire absolute kernel path twice in the
> cache key. This was already there before the series. I tried the
> following and the key now contains the path once. I checked the
> expansion only.
> 
>      $(call AUTOCONF_AC_CHECK_FILE_VAL,$(BOOT_WRAPPER_AARCH64_DTB))=yes \

Good catch, thanks. Looking into it, configure doesn't use any of these 
three variables any more: the boot-wrapper replaced AC_CHECK_FILE with 
"test -f" in 1396ef76ee6e, and we have had that since the 2019 bump.

That's why the wrong key went unnoticed. In v3 I've added a patch before 
this one that drops BOOT_WRAPPER_AARCH64_CONF_ENV entirely, with your 
Reported-by.
-- 
Florian

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
