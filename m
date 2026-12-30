Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EBBF606A335
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 01:23:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fPupHCM+
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 21BDE60661;
	Wed, 30 Dec 2026 01:23:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7DGOEc0Vf4Ml; Wed, 30 Dec 2026 01:23:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 3E2726067D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798593830;
	b=mnOXsnzYERTBPLDIIq1wpeEzDbEu5o4avx/qiHeQ0SO0dtWpZWYyNNMbVWqq6kLJuO0o
	 Gj5xQm6Gn7ITjL+RF9ssPAnYZ2GnOnbhB/tiy3TpTKCI0VVbX7KNhhAtySFLWNNJRgImj
	 9DpoBeqNmrI/iu2CALgrVV+MWRBJi9tJW6jXAL9rw/eS5RnOaSebciaHOdhMgMRknQcsX
	 oB8ku4F2BpzUnA5ernI3Nu7Vv6LQI94+Ayqo+nTyd+WeHn8iKmM0e3JhV/ErwypYOowK4
	 LlymjuWGIv09qL/hI9th/PgP2Jy2dMZYA8UAbFiXT/V0460FeAjqoMQ5xnznT6G9FcQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798593830;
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
	bh=9Ly6nFXzGkeGFLwiC3KX7goPGJH1U366t6HtM0Ol7Go=;
	b=dnHytWWNz4SHLdl4DxWo9Fx80BqA5DwRf7YuCjbMiUMs4RUWse7YOH3BDOtJcdpgOFc1
	 KqQb7VSFI4w5x+FoNvJSQfuqPJqkBBf+sHWC/u+ldrWxajHiDGopiUSTS8S7DcUqFNJ/w
	 iY+5Aa5wrw4jUDlu9S19g1pBQzDCAbxJGJAysCMkREFPzSXVYPvg/YMP7zZOIZ1ucSQUC
	 4xr8kgYBmclh9kaLEGc5+SlJvqwMphDxYPX/I3Fp0H2yF+iM4WfvlZfyzeT4TiRZn4Z2V
	 ofRpw7eI7tmPMo7/QcLbsaE55Ij6A3OtNvIBeix3fZIpB904c9WCMxw1FjThQjP5vRA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798593830;
	bh=9Ly6nFXzGkeGFLwiC3KX7goPGJH1U366t6HtM0Ol7Go=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=fPupHCM+IHNei5eEuUXutsfbfqNAt7erWFgLyeRovRoZiwb0tkNVlwjlG+K2aHfcv
	 dHVmz6f5L072w+a1QKCnGOHTc5RWwLb7d8kb/RqqSO9+GbsjbVM1MF38Lkd3F1i9U4
	 zEXfjFwjy6YYxwaZhWz7tz+2iaW/zBJwLccMxzUseS82jfoB7x5F/1wZMKiWyBVu0W
	 X1HiROj6EGBer17k2ugnuOZsa9XyLMMXl2UmS6E8kTb93+fWlE8pWUOzC9FMot/kG1
	 znLnwzPH6/PmJv9AQZog5c/ci5e5DAathHwNwa1tCCAYPKRJ+fl/oXKzBpa90t/uvC
	 gDvgq1pYBpocQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3E2726067D;
	Wed, 30 Dec 2026 01:23:50 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id E940BD7
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 01:23:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CE90680834
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 01:23:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L9keWfDxBrRS for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 01:23:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org AD996807B8
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1064; helo=mail-pj1-x1064.google.com;
 envelope-from=florian.fainelli@broadcom.com; receiver=<UNKNOWN> 
Received: from mail-pj1-x1064.google.com (mail-pj1-x1064.google.com
 [IPv6:2607:f8b0:4864:20::1064])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AD996807B8
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 01:23:46 +0000 (UTC)
Received: by mail-pj1-x1064.google.com with SMTP id
 98e67ed59e1d1-3b9515fb1b8so4170268a91.3
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 17:23:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798593826; x=1799198626;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=kpedWDsFN3xSMmAryzpDfkcR8OQg5FmekdXRsMLGNK4=;
 b=OeZiTXtI6JQVJb/R2oRdLPhIq16GiWY6rzAQTe+0Ega27d1AClqbCDFvFx2Y+Teqnn
 q5xQaGM1R1UXPeS2E4nJSz5iKL6gpuKQpTWuN+GkuFvjR0XWslc5r3jkDqoD5N/cYADm
 28bZ4BxtO5K3A9jQX0uw1mTU/h9i1sPNMb+n3D7CCfCPKBBczyvkGGLtEPleLuMQalhL
 RYpxnAJCAOln0w1AM5tVspTdCUtcN/eV5ZqoMMX+8XgIwurg0rYnd4l9X4lx/INtIgzh
 yhgKM6X/rDX8SJEdPQlGCKM5vyL898kAezHMSPnQ7zTWH8wIgnZBeQ45MgYpzToMbO6q
 lrGw==
X-Gm-Message-State: AB4q+uE+/TQCegtDWXEoValMP2tp/GiWmS7ClV14KeYuYR2U/QkAYoy9
 hrrGbqAzBW2SpIiaaNjZB4KTLwXxVODd5F3IyNzAF9630BcWCXWwiEICuyOSGDvQrq9buwPbVHG
 KSAj0c8R9H1omvws2l92UzO7nkxwtST+iEiofSSpOIzIvKiiuFXyK/MDNcwNZ9BmFAP+YM4Bu79
 DjkyE9MdnLgcyywsWoOpDdikaY9HX+8erOyAuRZ2bVTkSt8W5qb9W1cRbYtxDI9dnXmAG4WuYPU
 +kRAbrX0qAt5JZ8hg==
X-Gm-Gg: AZFdTZc2n+0D4PpZaRGnzjv4GgxRll1pzNrwKujhs7QyST7Uo67/SvS5N56IuMqPYoD
 nk8uHnLMDDoVCMkoWqbTwAuLXkxtQe6GzF1f+NE34tKAcZ0+h6oEFRpA/unBg/Q2qmnXQ1AeHYS
 OHKc5XIv2Lhc523oV9AsaHyxwsez0uTqQwAY33ieuJ8LQ5ETXDmzcQOaN6JpU5z99GlRT0Mrx4B
 YiRMT5qT3VIod0D5tl5GifwdaUVpBn9k8wqiyneUNtHFHlTrARk7rpdRn8Kndwux3p/w9/MQBOo
 BCxEJLeZTw4qXTtj4DLJmApAEJ80//c/8jjP+gRrXyNB/LM1IUDAysnsrtAp45zz1FQ8YYOonI4
 YUb+sPKGaa7Wu4somgyWeFrKdu/ESD2DLMrawlPo2+PLXS8K3AbU+inHuqfyLpUP72omhLxOCxt
 +WfPQ/CFWr5JPEfropjTv+GwUKE/LJPJV9R13qKJaTFyPn3BtF
X-Received: by 2002:a17:90b:2742:b0:3b0:a1af:e4fa with SMTP id
 98e67ed59e1d1-3bbbb48b6f4mr20876834a91.24.1798593825902; 
 Tue, 29 Dec 2026 17:23:45 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
 by smtp-relay.gmail.com with ESMTPS id
 98e67ed59e1d1-3bbed7689f8sm15122284a91.2.2026.12.29.17.23.45
 for <buildroot@buildroot.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Tue, 29 Dec 2026 17:23:45 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-38ab6e9c69bso6923497eec.0
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 17:23:45 -0800 (PST)
X-Received: by 2002:a05:7300:80d6:b0:386:ad86:21a9 with SMTP id
 5a478bee46e88-38b183470famr39049814eec.13.1798593824080; 
 Tue, 29 Dec 2026 17:23:44 -0800 (PST)
X-Received: by 2002:a05:7300:80d6:b0:386:ad86:21a9 with SMTP id
 5a478bee46e88-38b183470famr39049783eec.13.1798593823400; 
 Tue, 29 Dec 2026 17:23:43 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38ab4b131c0sm101275053eec.4.2026.12.29.17.23.42
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 17:23:42 -0800 (PST)
Message-ID: <84c6610b-4dd6-4023-acb2-2aaaf8f2b8b5@broadcom.com>
Date: Tue, 29 Dec 2026 17:23:41 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
References: <20261028213744.511429-1-florian.fainelli@broadcom.com>
 <20261028213744.511429-13-florian.fainelli@broadcom.com>
 <179829399189.3112765.3756580435547567713@benettiengineering.com>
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
In-Reply-To: <179829399189.3112765.3756580435547567713@benettiengineering.com>
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Subject: Re: [Buildroot] [PATCH v2 12/23] lua: rework post-patch hook usage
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/26/2026 6:06 AM, Giulio Benetti wrote:
> Hi Florian,
> 
>> +HOST_LUA_POST_INSTALL_HOOKS += HOST_LUA_LUACONF
> 
> Master has moved from Lua 5.3 to 5.5. I dropped the 5.3 hunk and carried
> the LUA_ROOT guard over to 5.5.1. With BR2_PACKAGE_LUA_32BITS enabled
> the target interpreter reported math.maxinteger = 2147483647 and the
> staging header defined LUA_32BITS. The host interpreter searched the
> host prefix and the target searched /usr. Please include the 5.5.1
> root-path patch in the rebase. The target result was unchanged after
> lua-rebuild.

Thanks for testing both.

Lua: agreed. I rebased on current master and dropped the 5.3.6 directory 
and its hunk. The 5.5.1 0001-root-path.patch carries the same #if 
!defined(LUA_ROOT) guard as 5.1.5 and 5.4.9, and I dry-run applied it 
against the lua-5.5.1 tarball. It will be in v4.

omniORB: thanks for checking the directory selection. I'll leave that 
patch as is.

One question on the 32-bit result: "unchanged after lua-rebuild" is not 
clear to me. Do you mean math.maxinteger stayed 2147483647 and 
LUA_32BITS stayed defined in the staging luaconf.h after a rebuild? That 
is what I would expect, since -DLUA_32BITS is in LUA_CFLAGS and the 
staging hook re-runs on install. If you mean something else, please tell me.
-- 
Florian

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
