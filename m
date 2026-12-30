Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6A85606A335
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 01:25:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bJgiXdYU
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A8E1860661;
	Wed, 30 Dec 2026 01:25:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CEzoAMDvgg6V; Wed, 30 Dec 2026 01:25:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org BDE516067D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798593952;
	b=ktTjcGNy0pyunxGQKl96uuSz+oli9Qp2Pf16nQ0lUgmeq7GQdTmo3YO3+ZLrE9AoQ4sk
	 lW3HiqtkKDEib8wuZiGQU+2T1eH2XQv2YugOPg5RTFlW04/Ia0sgW60Hvls/hTyaJv7J1
	 Qy9p2suxCwUK2a2i8ikC+9B+qAkN/wKMrpoUIqWAj0eta9KmNYTXUGZ9VzoO0kIMJgkex
	 S2Sj0uefKwFQgv5Jz86VJPvetW7668skzY1RuNYESYMWLgeC3GI9GldXqSIbalDLBrBhV
	 sT6Nq4sbusUmme5531kjkI9y9eEgtjmkhW7TOUpsiJzduqo4xF/HpthHddEiKQvdG7Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798593952;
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
	bh=6oDy0ZfUh13D/XHx+A1ryCX1CWXPUWsJG3IRJXgrGkc=;
	b=QWaxZBlOcuhiOTQhK5foEeCJa4OthCwMxvThUmBwXmXtWsZ2PpxMnaIwj/q8r1Nh/vfH
	 /EKlLKHfw5wl84pV+MHtlvke5zU0lM0R6FFssyMgq7ydOduEQXffCYA79hQDtE9wpZ56I
	 GKuCFkGrcJCv3NdbteTMNgpuMnWS8OCmppgamWegRjhG+PWnvbWTUmeSP/ABV6sN2Sua9
	 tYSg4l9/vByhf+9JjzykNR0q8MTO1l6Rcpz1BOQ8SQfO7yNMmjcZVFcrqVRXdtk1eWUQ5
	 96btoe8mkpqWktYevdhW5/AJxmmVimqoLBrYkwqg6/8mcLvUZ7usUw60UKl6uU7b4Nw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798593952;
	bh=6oDy0ZfUh13D/XHx+A1ryCX1CWXPUWsJG3IRJXgrGkc=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=bJgiXdYUEan9fxGA/zxdGUJPBwcvJlpXrKzNzpm6IencMXXzY71lYHkg8QVrfI03b
	 KwjRUqoMfGDohFyOESa/Ccr0id40tGmv0IAWlXuejRDzlb7RO10aE8OOHEbpV83Y4W
	 y2vpaVfkzE/GXHnAAwcdiLBhjbRizIjZN/MFh7j+xIfa5T0Mo3S4XBFzgBnyabGRdp
	 hDm94bgPGGXme7hxskOX7BI5xSz2Dt4aNuMQHkW62Tf0tEbvmTgVhvHicjlQDEau4d
	 FC4YMIAY0Z1qZxVkmUx+B8vSbLVv2SJAmVcrCN9U27By9J2K4LneI5UxcMVyRAddhX
	 V9kGNTO+qsR8g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BDE516067D;
	Wed, 30 Dec 2026 01:25:52 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 00A9A760
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 01:25:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DA9D1401A1
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 01:25:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p4UlnyRQUNpS for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 01:25:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 89CB040087
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::562; helo=mail-pg1-x562.google.com;
 envelope-from=florian.fainelli@broadcom.com; receiver=<UNKNOWN> 
Received: from mail-pg1-x562.google.com (mail-pg1-x562.google.com
 [IPv6:2607:f8b0:4864:20::562])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 89CB040087
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 01:25:48 +0000 (UTC)
Received: by mail-pg1-x562.google.com with SMTP id
 41be03b00d2f7-ce1b324c772so3766904a12.2
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 17:25:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798593948; x=1799198748;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=ae/nvCIe4i/haebWTtJoZeoPIoth4L1/fw5zqudpV50=;
 b=m0ym2Qfc8F0D2KeBLk42iBU+KQr5u175rjPYupQbf6BIiRu/FUpnT+ZatlLACaydGB
 tJHcd0W/IiCh2Itb9EaJmIu3vh7ZZCMKcEnp2uEYWVSm1mfqPg9AGbeLfXypXahB1/CG
 rzOoe9IrPvVyBw7h7Jk/R+6Fy65iyyK4CGKxSjspuspOzhQi4q183RLXY1TwXk+p0SLn
 JvcGy7ydxmS5V1U1EaWeLNOq0Buth/xyIzsdExmEbMDUdzGcXFQ22MPN8rcNnUWJSqfa
 ATefetdxOZo5rNK72VPJLCpixum6dGCUaz4VhPPLjloL8V4jY+dC959dytFdj0cs2/qj
 ZDKw==
X-Gm-Message-State: AB4q+uG26aI/hXcdloQprmRj93lvxrGnQU1gFX7T9Qgv9W5CBq74DHjx
 XUQgAaXdt7I2Pq3/Q/I7wc+jnJkpfdRbS4k10SbNK+DIRo0gjJFl0lxDcWbwiaZ6Gpv+40ugfHt
 jZkHuJic6yG+XUzuGPXVDEIN3Ik0K0uxpN3PidN/cbxuwvfobGN07ENiMaM9F+0FNR01X+aALx5
 FMlNK0iBKzFVwlsCs/v+8a/44T9aVIrnby3Xn8CU4ymR+BamEQV+D5UbSeWbpHtqe8UX5edAQP5
 5GnsIIdCTjf2iiXAA==
X-Gm-Gg: AZFdTZdZXBEY+9brVZ9UFpwPKbkI5YLDuZl+gt+EBGwRM+X9eIdERH7rmbHYqAOBp/J
 NvXi1mPcZbfZGOoI93GbtzeqzmRnft7LJ4fl7dEMBshtZgoIfsN8fO6V78hnNqu6MAaaMbFZpkS
 FUtIf2bzTbR1EgRwrHHDb+gp7iT5vxzs7v0FuiGlnFBVwEcW7rSWdvqLekBd9xlMflrUtTIrkr0
 45pjz1u3fvLzUkPI2l37oFZQtDCfnO4GPNW/rHIUgIEzAcIshmmvhKGRYwt8xZeji+jB26wdAJ0
 /WThtJmFt3cahktKbSPmXonucaMRVr3r946AQHr4kGLr75yLxocIh/UdCpUqJBHnJ7OMWzuLcJR
 3l9v2Brum+bzetyp5GRV2smSEQyYJ76sWouaawYFRC17mWKhVJj60qNa208Rbq+Ghc7V6YKpoEn
 pGYErzWgYLFaWoh2uEll6gNs7JNWT5OTibm2KcIJjD/w+5PW0u
X-Received: by 2002:a17:90b:2686:b0:3bc:a88a:5b99 with SMTP id
 98e67ed59e1d1-3bca88a5ceemr4049867a91.35.1798593947813; 
 Tue, 29 Dec 2026 17:25:47 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
 by smtp-relay.gmail.com with ESMTPS id
 98e67ed59e1d1-3bc2b8f716fsm12542395a91.8.2026.12.29.17.25.47
 for <buildroot@buildroot.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Tue, 29 Dec 2026 17:25:47 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f70.google.com with SMTP id
 a92af1059eb24-1b608b74904so6965008c88.0
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 17:25:47 -0800 (PST)
X-Received: by 2002:a05:701b:4519:10b0:1c6:f29b:c3c with SMTP id
 a92af1059eb24-1c9b731bc18mr22663296c88.14.1798593946043; 
 Tue, 29 Dec 2026 17:25:46 -0800 (PST)
X-Received: by 2002:a05:701b:4519:10b0:1c6:f29b:c3c with SMTP id
 a92af1059eb24-1c9b731bc18mr22663277c88.14.1798593945328; 
 Tue, 29 Dec 2026 17:25:45 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm101637171c88.10.2026.12.29.17.25.44
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 17:25:44 -0800 (PST)
Message-ID: <db03ea2c-7a0e-4a99-8445-ea9fd140e8d0@broadcom.com>
Date: Tue, 29 Dec 2026 17:25:43 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
References: <20261028213744.511429-1-florian.fainelli@broadcom.com>
 <20261028213744.511429-14-florian.fainelli@broadcom.com>
 <179829399284.3112765.7315120220368178349@benettiengineering.com>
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
In-Reply-To: <179829399284.3112765.7315120220368178349@benettiengineering.com>
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Subject: Re: [Buildroot] [PATCH v2 13/23] infra: host packages inherit the
 target extra downloads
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
>> +ifndef $(2)_EXTRA_DOWNLOADS
> 
> I checked host-perl with this change. Its download list now includes
> perl-cross, which the new extraction hook needs. Can we document how a
> host package opts out? In GNU make, ifndef is also true for an
> explicitly empty makefile assignment. Would an origin check for
> undefined be preferable here?
> 
> On 10/23 (packages: sync host and target patch hooks)
> 
>> +HOST_ICU_POST_PATCH_HOOKS += ICU_COPY_CUSTOM_DATA
> 
> I used a small marker file as ICU_CUSTOM_DATA_PATH and ran both ICU
> patch targets. Before the change it appeared only under
> icu-78.2/source/data/in. Afterwards it also appeared under
> host-icu-78.2/source/data/in. Is the intention that native tools use the
> target's reduced data too? I checked the copy, not how the tools use it.
> 
> On 17/23 (package/perl: apply the perl-cross even for the host variant)
> 
>> +HOST_PERL_POST_EXTRACT_HOOKS += PERL_CROSS_EXTRACT
> 
> I ran host-perl-patch on 5.44.0. The host download list includes
> perl-cross 1.6.5 and the relocated patch applies to
> cnf/configure_args.sh. The native build still calls ./Configure with a
> capital C. Is the extra host download needed before host and target
> actually share a source tree?

Thanks for checking these.

ifndef $(2)_EXTRA_DOWNLOADS: you're right that ifndef is also true for 
an explicitly empty assignment. A host package that sets 
HOST_FOO_EXTRA_DOWNLOADS = to opt out would still inherit the target's 
list. In v4 I'll test origin for undefined instead, and add a sentence 
to the _EXTRA_DOWNLOADS entry in adding-packages-generic.adoc. It will 
say that the host variant inherits the target's list unless it defines 
its own, and that an explicit empty value opts out. The $(2)_PATCH block 
just above uses the same ifndef pattern.

I'd leave it unchanged unless you'd like it aligned.

ICU (HOST_ICU_POST_PATCH_HOOKS): the hook is added for the host variant 
because the two variants will share one source tree, so a hook that only 
ran for the target would act on a different tree. It is not meant to 
give the native tools reduced data. I only checked the copy, not how 
host-icu uses source/data/in. I'll look at that before v4 and say in the 
commit message what the host build does with it.

perl: the host download is needed even before the trees are shared. 
0001-configure-keep-_GNU_SOURCE-in-build-flags.patch patches 
cnf/configure_args.sh, which only exists in perl-cross. It now lives in 
package/perl/, so it is applied to both variants, and host-perl has to 
extract perl-cross first or the patch step fails. The native build still 
uses ./Configure, as you saw. perl-cross only adds files. I'll spell 
this out in the commit message.
-- 
Florian

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
