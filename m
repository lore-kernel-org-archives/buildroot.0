Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B14606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 04:21:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DyCHQszp
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BC1A340368;
	Wed, 30 Dec 2026 04:21:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gJ0EDnd-B_TV; Wed, 30 Dec 2026 04:21:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D7E4040396
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798604491;
	b=Fyj5a6WysU09hO/jJttBGwAflyge6qPPiN/mdrjKWn0khKv8nDySVWVQAKfXwwG5o3uD
	 jQAQX9oRzLG03QL6RRMv9kSHtwVwyloF4ykyvWFo9nhq+zGaecp7tfvFEpqzc5x9LY20Y
	 f671TGFTC+Z8flMQAvXDhCFTzkll3fqeunkUrpPN1kcwX87abvZFUtccXDlrSh/NVWaRd
	 H/nwXdNeJetG/7APY2utyESLJKK0ZDupAcMdaqhd8VSktwLEdSUWKb4GOYPAk/lCDmNZN
	 lHTHLUaYwaztJlgitCZsqKIJiWTxQhPf0+m1T+GXPbaFGj/mu79mzEpX3YlyvZgHy1w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798604491;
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
	bh=ql6m9mz+Pq+X9d5bnkM6JH575PSqJFcKIs6JNprXt3w=;
	b=OJuTmnX5l7tVgQD52eiYhGXaGC6dAHU0Qf1ByUN27FyQlhU4t3SbrzTDSGAlBvNU7VTU
	 3B3PKPHO3QaRfyZj15GSUwcazG1TsiIXNeiKKu3F6NGCtRtWQsnr+VFF1KXPfL+DT6AvJ
	 VIkXWUczeIyTLmJ723zeQKPd1pCY18wjOjG5arPRoBC+cS5EaHcZKH7OFbCYSy3eh2htS
	 VGUx9F5rELuddwuxG7V+rM0ynIuPegjJX6FqE/NjBEtcgEBFX529a4wXDosPDQuKfr4vd
	 yZHL25gpnqSQjZp7RrM0HxmiuriFTJcnHnPu+2yB/W22QrrTD8G0uEbZx26bEU3amVg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798604490;
	bh=ql6m9mz+Pq+X9d5bnkM6JH575PSqJFcKIs6JNprXt3w=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=DyCHQszpgqJjmGI+2ed6rcLIGM4SGMR6eGi31k86Wnb4tW0sPopUVsMf7cyfdccok
	 8MspJl4PQzKhYzkMJqpma5dByGO2XsWDvvuUxE6tvPOk/g2Ae4IlB9HIM93lgsAjHz
	 nIPigB/Dvfgb5saCJlhpiAFnTDmhcjjtTJ4tQrBQKl1pcmt3vcP17H/8QaacXt7UDF
	 IQGQQB/4BSsLSxgamoNFIoaxGLS4QD5Xjd0Zm8w15P1zgzr14/3jVfPpKA03fE61dr
	 Ut5MUgeLwxnl1ZERfraow2+IW7ByrjuB/eO4klfhv3wGReiI0xgIP2vDeJWZzDRy24
	 +8Sf/+gDBtnsA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D7E4040396;
	Wed, 30 Dec 2026 04:21:30 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9C5CF3F3
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:21:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8249840396
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:21:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 39JJTslvsn1v for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 04:21:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2F04140368
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::464; helo=mail-pf1-x464.google.com;
 envelope-from=florian.fainelli@broadcom.com; receiver=<UNKNOWN> 
Received: from mail-pf1-x464.google.com (mail-pf1-x464.google.com
 [IPv6:2607:f8b0:4864:20::464])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2F04140368
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:21:27 +0000 (UTC)
Received: by mail-pf1-x464.google.com with SMTP id
 d2e1a72fcca58-8f24950ad78so2756896b3a.0
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 20:21:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798604487; x=1799209287;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=nd7dht/3jPTaWYyzOb4C2I138YFXU8pFuBVg3jhObJw=;
 b=heNGnzWDNpCFD1TiDSfXXyOcxLocBkmO1YUWY5pIZYIO/TN/eQM3xBQ/DkIrwDLl9w
 /VPbXGZ1S7wQpDfdjPAAYthhNlOPOUDkuT+JXfCP1B3a/jesv+oFbrFVyqR2QYlE1piu
 q6s+BhhyA1Ndkce3ZrHYBR4edVc+fMcjJ/t+ssOSKup6qTebdCO6u8tizTmY9dXXKIwQ
 Wp2xip75dFm26XTMbd4PbV8fQhKPf6jWAC7qiv78YAt2MA+abEcDfY97AMWUNIbWIUhD
 5bwLFVIX+/WNjaGJRUlYElXIsWV+GiEpCr8tFAgDZXY3JnAZDQxuldOOeXRxY2bf/vUT
 XnOQ==
X-Gm-Message-State: AB4q+uGkpQXlpbMGS/J5AmdNKty+ScuxU5+ZfP1DXN3PvWH1rvPUuhXI
 ba3wStU6I0+SjXWnOqVpFJk7KRredixCEyYkAysicFNdDr9IN/mq7GYd4SVe034gxJ19Pc4FZtx
 GzeDitikaRf72hpPKfoscfPbp5WLXDteS/sNZKSijpuhU3pG2p5g2kUmB1Pqilq4t3gMYDzhAlT
 02UiAp4nv7uTrjMJ+M+7SdvrVpUpst5BRjsN8PJZ8C/eKQAHxzqIi9PvXSK/EeMxTMzk7MeTQoA
 vR+oXOvFz6/Mjs/9A==
X-Gm-Gg: AZFdTZeDuHmmAuoo8clhHDvmNs7oOLN9hYdEAovCTuJdCsST1Yk3VCMnWzNJk0HXHwR
 5PmDoCm6FjNOtaiyrMNiKPgXIsct3wEPCL9LlsPkOHzCDF3BQLu1eB/2X3hqMD7cpzGoD/fT8TR
 QDYFe7qXbsSAaZxHSX2q/T82W5AAJsxhaWbFDY9kJay0/+Y7+avZ6hWVkRGX5bEK7Wkb4owkQI7
 HeKkKZC5yq44SXqXQ7a+18/VUH09/BKmFtjyC3qfd9j2hGpEv8OgyINLvo7w8IJayNQlTvatXmz
 0vvT6xFGECx4uPxo0jcx4gx9hk+Zz1Pk94eovUcOKBEkATy4/dNEw9hARc/uzmASdC26koutn2P
 clPNQp3a1Fn6BbnbNTXvzllBEX8me/HxPLBiWKUYKVj18ifkIO57RvRQQhxn9dkHuEzGQk+9R36
 DMTRSRVM3Tvc3novHJ0NRxX1PmXUqU37qzBPrnZ91wEbUk0JAVB0Qavg==
X-Received: by 2002:a17:90b:4a4e:b0:3bc:4920:aa9c with SMTP id
 98e67ed59e1d1-3bc4920ac5fmr10487600a91.17.1798604486762; 
 Tue, 29 Dec 2026 20:21:26 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
 by smtp-relay.gmail.com with ESMTPS id
 98e67ed59e1d1-3bbab8b4abcsm18200240a91.6.2026.12.29.20.21.26
 for <buildroot@buildroot.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Tue, 29 Dec 2026 20:21:26 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f72.google.com with SMTP id
 a92af1059eb24-1b5fdc87a7eso7039000c88.1
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 20:21:25 -0800 (PST)
X-Received: by 2002:a05:701a:cc01:10b0:19a:20d3:a3d6 with SMTP id
 a92af1059eb24-1c9b26d2bf3mr24590855c88.1.1798604484757; 
 Tue, 29 Dec 2026 20:21:24 -0800 (PST)
X-Received: by 2002:a05:701a:cc01:10b0:19a:20d3:a3d6 with SMTP id
 a92af1059eb24-1c9b26d2bf3mr24590831c88.1.1798604484098; 
 Tue, 29 Dec 2026 20:21:24 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c16074af22sm95098005c88.14.2026.12.29.20.21.23
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 20:21:23 -0800 (PST)
Message-ID: <c86c5db6-cf81-416a-ae98-a64bdca0d926@broadcom.com>
Date: Tue, 29 Dec 2026 20:21:22 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
References: <20261028213744.511429-1-florian.fainelli@broadcom.com>
 <20261028213744.511429-23-florian.fainelli@broadcom.com>
 <179829401687.3112765.8412299283096319103@benettiengineering.com>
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
In-Reply-To: <179829401687.3112765.8412299283096319103@benettiengineering.com>
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Subject: Re: [Buildroot] [PATCH v2 22/23] package: read kernel headers from
 LINUX_SRCDIR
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
>> +	cp -f $(LINUX_SRCDIR)/include/video/sunxi_disp_ioctl.h $(@D)/
> 
> I found ten defconfigs that still read kernel configuration fragments
> via $(LINUX_DIR)/arch/. With the fragment list from
> stm32f469_disco_sd_defconfig and an override, the first path expanded
> under build/linux-custom. The fragment was in the source tree. Changing
> the first path as below resolved it and left the board fragment alone.
> 
>      $(LINUX_SRCDIR)/arch/arm/configs/dram_0x00000000.config
> 
> Could we migrate those configurations with the Linux change? I tested
> path resolution, not the boards.

Good catch, thanks. I found the same ten defconfigs (stm32f469/f769/h747 
disco, octavo osd32mp1 brk/red, ls1028ardb, ls1043a-rdb, ls1046a-rdb, 
ls1046a-frwy and lx2160ardb) and moved them to $(LINUX_SRCDIR)/arch/.

Since $(LINUX_DIR) no longer holds the sources once the kernel is built 
out of tree, I made the change in the "linux: build out of tree" patch 
rather than in this one, so the defconfigs stay valid at every step of 
the series. I only checked the paths, I did not build the boards either.
-- 
Florian

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
