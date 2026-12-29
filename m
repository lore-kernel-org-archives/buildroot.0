Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F45F606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 22:17:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=EP8Y7eyb
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DD0EB40547;
	Tue, 29 Dec 2026 22:17:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SATVAntanEm7; Tue, 29 Dec 2026 22:17:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 054254057B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798582640;
	b=qNS0bCRc6bJFbwo4dcdddwclcm2ZOihI/AMcz3lRkU8DFT7o7OiLamjH0dZeJi0iK2yl
	 raghghYnwFTE3GOe5lpziBnODbgoaC3T+HGp+FQEgjYJzn2pnhay2DaS2yW5J3iISj6on
	 VdL1exEv9gWNupv9bqRoC/EqBO6RMJUzCHqInHfLjjz64hHDgB9iX08/8Wh4fwiaVe1JW
	 PrMqdzs7op1+AJl74AP++aK/ESNCQVjK9QeCsnDvcXbJuOFPHpzBqYcP5kAJl/SwFKBrj
	 aw/rjBj/z5ipLMMwJ2KBh/O2ua/hVmzWrMIaasTuTLEwfAGNUfaL3hyTEYz0E7Nfjxw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798582640;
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
	bh=hRxmVrNRwKetZjeLkfkPyok0JWTkXD08CPQgikCEEqA=;
	b=mrMlm/yuyhwHTROy44Ka4ELqhJe+2A6bV4edD/9Wi5zG6fhNqQC2JoCDMgiIV9xPfQQm
	 WJLr5SlDRox0TEVEtXZ9GzE5TxoRHiLJNN/CdaWheEwyXA5g5XaZJwokT3x953I65T9OV
	 vKoSFzVLf4OOe6ydQjvaYb5jyvk8tdu5ZG7iPgw3E/7NN09f1GFtCXZje74/tndmNUQcF
	 3/PrzQOWUJSahtfcjsmd4b7bDZVO+DDWqLItSP1RrXMl3iW593Y/P5f6bXMe/PkTu3y9j
	 4tyAFADOpscEInqnypsNyjh86okIWAH+fK7KjA2JTzczWFqvRMslnP/lobCj45sHMRQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798582640;
	bh=hRxmVrNRwKetZjeLkfkPyok0JWTkXD08CPQgikCEEqA=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=EP8Y7eybX7AkRMkBDjm+eHT7OfLM8dHQFklHmT5P5pecNLcSHctuxgOZKXVzoLJMH
	 CFfSTbStEOgrd96PThQcmG47l98iRH80KxznqnLGbWPjF1ppo5xTMMg3t/mqitgwBC
	 c4jNGuXX32lgTOGtOtBH9cr6yZW8GD2uI6M2G3l/+0yuxjd27U7D+msFJw833dgjkn
	 nldrMUiQv6EmWyC6EwxQm9QE6q5n1A3a82fkLdTrZV+VMMwgR+kfMDWhEiHFcjY4nb
	 xnF95GKrllDwt8m+btCgbbj3OFUQp1Lq84rKfsZY14rYuq+tabQDU7qbGw3Iw0c2hJ
	 alYFq9ax9j4Tw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 054254057B;
	Tue, 29 Dec 2026 22:17:20 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0DC8D3F3
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:17:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id F38FD40127
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:17:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Xyjtl5c-FCI1 for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 22:17:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 5183140087
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1362; helo=mail-dy1-x1362.google.com;
 envelope-from=florian.fainelli@broadcom.com; receiver=<UNKNOWN> 
Received: from mail-dy1-x1362.google.com (mail-dy1-x1362.google.com
 [IPv6:2607:f8b0:4864:20::1362])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5183140087
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:17:16 +0000 (UTC)
Received: by mail-dy1-x1362.google.com with SMTP id
 5a478bee46e88-38ab327ff1bso4300849eec.0
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:17:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798582636; x=1799187436;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=lrjAGeIvKG3d0kHKmYtDVhMMHoae5u/aKSHhAMVl68U=;
 b=WCcYlfFSFR4PZsyfYGZdWkUdl8yQNUjHhvwBqYvAA5k/jL+YXA7ZQoqFGa7IpbWF55
 FEzeFviy4L4tSj9ju40VpuZRV8fjPUU70rCIHCGJzGNkUb7A9CoPf6CfeKF+BatLxu4x
 pxGMth4g5hJKtsof5MkTXMmTs0JW2XKfM1CoyC+p3Z5DqHTfUb6oZPa5PaobJT23x5VH
 cUnlZdkcQzCZVLmdrEaR7C1EIRw11Q9JiXM6sp+Dkn+ut5+QsZLJgHduR9Vul1vyr2YU
 vrfheOrIlKh8Xye6IWNbky6H/eCFkVdqpwYwDE7mdykZHDID3iaKGg0JWcqMM8PoNJDr
 k8kQ==
X-Gm-Message-State: AB4q+uHn+taXkodi5BEm8FQTawlz707D+9ABD7MBrUOwKmQVfu7tURk7
 l1T78/WHH4w/GOwU0EBJo3dqZ98eVynlW+xxHN07CQoeL9zR8OM1/llE7KDimftjAxvOvyLB9Pt
 AFQ6x2a4tBAGV4tsqH6trRm6/5/ovFTLullXqNP7N6cus4hxnThyJv6Y1au4CiToX4MuX5k1qL6
 8j+w4Pa+3HvPDW29CaqYqsmqav7K/GT7E9GAKlDNqGnHyp1ucLkIUwZ/Z9+RBF3ZvXcgSlRayDK
 OJDfkVUjlu3N5x0ow==
X-Gm-Gg: AZFdTZfCdI2x7V625AAs6AnUyf3ywQYF4KEXNLxzyYOACILcaMiarEv6Oz7j7zWP6I5
 PJKDBMAyzrTktYRuooG9WGPIBJS8dyDZVzKAGG4s1KkSkpCJzNZ1aGSuVhw11T9rykCB9x70T5Y
 V6/x56656EFtOOAKlVZ5q/rc5eTe4ilEZzuSjPcpAgETS8eUVuFn25+nnH22iCEIUwB0ImifTOc
 5uK+KQmUliF1FXlva62Xwd77CAthaoOXTlKtObyUowC4FinfrzR5gHhBAoKG0voLjgY4Azu05mL
 rxISUehGJY2Ud8QUxG8dUU02enh8wkJ08Ehypeyt3fNmF5al7tzKkRkZGIUdOfGNQ4QMg4UzIVo
 Tho1PLuNJeufweh3TM2+A0WT7Qi4IvYqs7hBnF5xxUpdPm8x+zND3T6eovnL8logVhf1r9Gvf1T
 o3lg/I/DbrUFKNmv/3V6AS2YonvNuPWYfsu8iiPpXCNQJgLX+Bb1Y=
X-Received: by 2002:a05:7300:4305:b0:38a:a118:b2bb with SMTP id
 5a478bee46e88-38b278ad987mr37630044eec.5.1798582635568; 
 Tue, 29 Dec 2026 14:17:15 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
 by smtp-relay.gmail.com with ESMTPS id
 5a478bee46e88-38a99ccc7f3sm1544182eec.0.2026.12.29.14.17.15
 for <buildroot@buildroot.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Tue, 29 Dec 2026 14:17:15 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-3425098ae4bso8917022eec.0
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:17:14 -0800 (PST)
X-Received: by 2002:a05:701a:8142:10b0:1ba:87f8:19bb with SMTP id
 a92af1059eb24-1c9bb0c0c2fmr23581785c88.10.1798582633615; 
 Tue, 29 Dec 2026 14:17:13 -0800 (PST)
X-Received: by 2002:a05:701a:8142:10b0:1ba:87f8:19bb with SMTP id
 a92af1059eb24-1c9bb0c0c2fmr23581755c88.10.1798582632840; 
 Tue, 29 Dec 2026 14:17:12 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15e18dd03sm96393113c88.5.2026.12.29.14.17.11
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 14:17:12 -0800 (PST)
Message-ID: <4c7e9995-7478-4145-9acb-bfd761ffef58@broadcom.com>
Date: Tue, 29 Dec 2026 14:17:11 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
References: <20261028213744.511429-1-florian.fainelli@broadcom.com>
 <20261028213744.511429-9-florian.fainelli@broadcom.com>
 <179829398897.3112765.2228316726086760657@benettiengineering.com>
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
In-Reply-To: <179829398897.3112765.2228316726086760657@benettiengineering.com>
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Subject: Re: [Buildroot] [PATCH v2 08/23] package: use <pkg>_SRCSUBDIR where
 <pkg>_SRCDIR used to include _SUBDIR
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
>> +	if grep "^all:" $$($(2)_SRCSUBDIR)Makefile > /dev/null; then \
> 
> The Hare test joins SRCSUBDIR and Makefile without a slash. With an
> empty SUBDIR the expansion already ends in a slash, but with SUBDIR =
> src the test becomes srcMakefile. The make command below uses -C and
> looks inside src. This also predates the rename. I used
> $$($(2)_SRCSUBDIR)/Makefile instead. I tried that with hare-dbus. The
> probe then used src/Makefile and still found the root path with no
> subdirectory.
> 
> On 16/23 (package/{ffmpeg, libvpx}: use $(@D) instead of $(pkg_SRCDIR) when possible)
> 
>> +	(cd $(@D) && rm -rf config.cache && \
> 
> I compared the expanded configure recipes for FFmpeg 9.1 and libvpx
> 1.16.0. Both still remove config.cache from the package root. Neither
> currently sets a subdirectory. I'd keep this conversion limited to
> packages with that layout. I expanded the two recipes separately after a
> dry run stopped at host-nasm. I didn't compile either codec package.
> 
> On 19/23 (packages: replace $(PKG)_DIR with @D where possible)
> 
>> +	$(INSTALL) -D -m 0755 $(@D)/php.ini-production \
> 
> I checked the install paths while rebasing. The ncftp and pciutils
> commands expand under their own package trees. The PHP command also
> copies php.ini-production with mode 0755. That mode predates this patch.
> I'd leave any change to the mode for a separate fix.

Thanks. v3 starts with a separate fix for the missing slash in pkg-hare, 
with your Reported-by. I've kept the $(@D) conversion limited to ffmpeg 
and libvpx, and left the php.ini mode alone, as you suggest.
-- 
Florian

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
