Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46CC2606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 04:10:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Ke9BAb9F
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F229F606B1;
	Wed, 30 Dec 2026 04:10:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id joJojIBtX5Yi; Wed, 30 Dec 2026 04:10:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2F00C60681
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798603826;
	b=gOyCMVdpJxS0plQ/JPkcnDBmXbAjpRd2taC6aQByMvWiIfsECyIUIIhOoNu6IL/JkiZ8
	 1EugG7iswjn8bCQ6SHbg5LnA+kKf34Pyz8gxOyE6dhK+2L65jzjNn1bfbV7O/UI1AeRYl
	 zOyuDjhFXaAew2DCQU0SXJYtt/2F8h8TRoRhbfWNhcW3fLuHwjIhwAr9ef+MpOp8niWUd
	 B3WTjGK6yBw7qVQaJ5y7cHYyakvE6Nb8Msv1XDaJtY7J55WIOBvsZAxHvynAdKCd7dQqr
	 YJEFPJmVtU38zt8wbUyosYLXH3HGqbw+R5oWiVLd0iKXBFDDMZUh9a9LKsDjQYxvkRA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798603826;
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
	bh=4Vtq61JJ/91ctRsa5GYfj1Etpd4NpCyOnLGNncvoBYY=;
	b=OjmtISah3wh/JDyyCjZrWXTfc0mVFwzT9j5cbjNWy6zOdTeiPMvo1Xmq8MnmW/XgiQmY
	 /FfZDkkUbdCv2bOkOeb9f47bh5vv4XovI/M8obc8iirPlNc5yEJe347DLU5u9QDgIQALU
	 SLICOPMEo9/EuGNpGrsuUMdtPILgoruq1fFKJqZYnU0vecRbgiNvOf+TxAS0sW9dW1Dlz
	 2bR3kq/0yCyxGJSuLsnPuKSCKk6aXxbgLPvUrC8DjW3LidlWJpVXpzJ3nSwoNgoykGy8r
	 a7lmHqkBRKAWBldeb5GFF4OSfak67CN1NxnXbDhrvNiIibO+i/yxT26UjTwcNTSfAzQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798603826;
	bh=4Vtq61JJ/91ctRsa5GYfj1Etpd4NpCyOnLGNncvoBYY=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Ke9BAb9Fr8U4rnwtzIFktc3Nkr76RMIqdhPcd76vMi5RfykmejbmSfIDq4HHJOa67
	 nHleNQJdCYYN6ksDj58IHBZiDCRBRdjiVKYlJ/169gsVwffhqoBk3GZG2Juvb+etdJ
	 E7pMtkcBGf9VCCZJBZ62Z6WbuxBex6Km/N6PuTfXB73hwBPsNQH5dVu1zc+Eyyqohn
	 pC8xofYgawffeST+npyUO0sY/C2XiasfdDocgUh14VuE0wWjLBuvAyZ70VMOS499aa
	 sWVwpjv4RtMaZtzG/oqiZC28OYCV2zhDr+0UPioXNDWIrXjTsBKqNkAhpKqmGbHPHY
	 eMc15JZKZKjxA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2F00C60681;
	Wed, 30 Dec 2026 04:10:26 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4517C1A6
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:10:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2B5C760681
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:10:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xV1e-03U6AM3 for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 04:10:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 9DB5160678
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::561; helo=mail-pg1-x561.google.com;
 envelope-from=florian.fainelli@broadcom.com; receiver=<UNKNOWN> 
Received: from mail-pg1-x561.google.com (mail-pg1-x561.google.com
 [IPv6:2607:f8b0:4864:20::561])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9DB5160678
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:10:22 +0000 (UTC)
Received: by mail-pg1-x561.google.com with SMTP id
 41be03b00d2f7-cc4aa18f9afso2380131a12.3
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 20:10:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798603822; x=1799208622;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=9u78sVEKR/4M68IdDxqlPlY2mGQzasZz5P3Nm2BCd3o=;
 b=F0qWRmd52QZjwQKACf4NZuyT5cM2QbwSxyx7/k+uvDwKi4S+xKPezSazCbEKGfXW4h
 085bOY9vcT6a04dWdrkfjxCSaEehpj2WRtN8ffp+R17H2Mm1wR8XUF04e1cXiEviaWAp
 IJkSC42VC+qjjwN/1M86n8xgFTrYM3/tgWSeCfrBsa0+rIiqMesoYmtv6WVCaXBTzrX7
 a8MW7SnHHOwrP2/p6/FgZ92TfPVGRLntOYYZ85yHwhKA9QCfIJPnT0tOqp4CxHFm9wdN
 hkrCmFVb+4AZ4hFwD9Sl1oMvM+oOg6Davwex25totPdeOzq7nWaUU9Vo+wG92Hb9o8kF
 vZww==
X-Gm-Message-State: AB4q+uHIKCz09ijNI5YTEbeVQix4ZpCsiPIUdXWFY+df7uqz9Xrat/wO
 RPLCv/5NXUpWCCsUhMRHrPMlGBtnPEsY5ugGjKV20kJuxtWHTKhYyGQglcjrsZdkGZ7F3mEWD8/
 DLqAbzgxOvURmKoTtC+PbbT0wO9yKysxZKbNHlrewMWPW4hTkk8JWL3K5nVN7liqTdiXq+Mx2Xd
 cxBfuYZUMpnzz5lU57z3HBr/jS2toiWA5H3LT7SCePaelyLX1oRJAsC34I4v898ik/aT6pcVwta
 DPCcKtS1hCdYHtALQ==
X-Gm-Gg: AZFdTZcnLn0jwUkrsd8GfWUwHe4IyVxQhbzQ2qHtqmHb4lP6ouoNvmSrNhW8wawgYJk
 l8OTKooZ+MiOwRZZtOU4PrGfNdMshMb7uTA31xwESz8TP8/9RZA2+IkUAHDdnbPwij/Hp4UR9ic
 SXB5eh/qay+3OeEBWE7nUlQL1KbQhX+R9ijgey7yGm4yzgg9eV8rO3CH1MuDantBlouO15md9Cx
 RVgPa8QiGcrxBs9/SHussVcXLvEsaGu+P5rUHolkffD35Z5BaIhQ8J1zdgILtMwS4kVbOqmPF4v
 8yKkAiJmaxu0BDdHpvun2jEBdy4dpIcfHq8tjTHrI9yOqnEqjZdJvGFC3GBcohz9zSp/LxbOnt2
 IJI1OLin20J/MSZNvp29RLRoCSVQeCCtUutTb9UY8L5GyCAu/Z5sRMjLApd9p9+2IrPyioBco6g
 qgXj2ggupi5rJgxC0avrZknEfzr5Zi1neUTWEPNkU0P0mtH2ybvYQ=
X-Received: by 2002:a17:90b:3c83:b0:3bb:b70d:c741 with SMTP id
 98e67ed59e1d1-3bbbb7d9f7dmr17447826a91.58.1798603821789; 
 Tue, 29 Dec 2026 20:10:21 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
 by smtp-relay.gmail.com with ESMTPS id
 98e67ed59e1d1-3b9c4275ddbsm11545311a91.2.2026.12.29.20.10.21
 for <buildroot@buildroot.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Tue, 29 Dec 2026 20:10:21 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-38d06971444so6769304eec.0
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 20:10:20 -0800 (PST)
X-Received: by 2002:a05:7300:181f:b0:386:3e56:d039 with SMTP id
 5a478bee46e88-38b2783ccdfmr38543933eec.9.1798603819878; 
 Tue, 29 Dec 2026 20:10:19 -0800 (PST)
X-Received: by 2002:a05:7300:181f:b0:386:3e56:d039 with SMTP id
 5a478bee46e88-38b2783ccdfmr38543892eec.9.1798603819113; 
 Tue, 29 Dec 2026 20:10:19 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d3eff0d06sm35420824eec.17.2026.12.29.20.10.18
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 20:10:18 -0800 (PST)
Message-ID: <08cb195e-e52d-4d2b-897c-e640435d3e00@broadcom.com>
Date: Tue, 29 Dec 2026 20:10:17 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
References: <20261028213744.511429-1-florian.fainelli@broadcom.com>
 <20261028213744.511429-16-florian.fainelli@broadcom.com>
 <179829401415.3112765.8139348987455560066@benettiengineering.com>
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
In-Reply-To: <179829401415.3112765.8139348987455560066@benettiengineering.com>
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Subject: Re: [Buildroot] [PATCH v2 15/23] package/libtool: also apply
 libtool-patch to host libtool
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
>> -HOST_LIBTOOL_LIBTOOL_PATCH = NO
> 
> The host and target libtool builds passed here. There is a second effect
> in pkg-autotools.mk. I checked fbv and its pre-configure hooks go from
> AUTORECONF_HOOK LIBTOOL_PATCH_HOOK to just AUTORECONF_HOOK. Could we
> mention the effect on fbv here and point to the patched host libtool as
> the reason?

Yes. I added a paragraph to the commit log of this patch. fbv is 
autoreconf-ed, so its pre-configure hooks go from AUTORECONF_HOOK 
LIBTOOL_PATCH_HOOK to just AUTORECONF_HOOK. That is expected: the 
ltmain.sh that autoreconf copies into the package comes from the 
host-libtool install, which is now patched, so a second patching is no 
longer needed.

> 
> On 14/23 (package/libtool: use post-patch hooks)
> 
>> +HOST_LIBTOOL_POST_PATCH_HOOKS += LIBTOOL_AVOID_AUTORECONF_HOOK
> 
> I built host-libtool and libtool 2.5.4 with the full series. The
> timestamp hook is now first in the host post-patch list, ahead of
> UPDATE_CONFIG_HOOK and LIBTOOL_PATCH_HOOK. Both builds completed. Have
> you also tried reconfiguring after touching libtool.m4? The old
> pre-configure hook ran again in that case.

I hadn't, and you're right. With the post-patch hook alone, 
host-libtool-reconfigure after touching libtool.m4 fails with 
"aclocal-1.17: command not found", because the build step tries to 
regenerate aclocal.m4. In v3 the hook is registered as both a post-patch 
and a pre-configure hook, for host and target. Reconfigure now works, 
and I noted the reason in the commit log.

On the ordering, I believe it is harmless: UPDATE_CONFIG_HOOK and 
LIBTOOL_PATCH_HOOK only touch config.{guess,sub} and ltmain.sh, none of 
which feed the autoreconf rules. I only rebuilt host-libtool for the 
reconfigure check, not the target libtool.
-- 
Florian

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
