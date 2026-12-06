Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F3F9606A33F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 12:49:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qELmjNLM
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6732140643;
	Sun,  6 Dec 2026 12:49:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P-HIhOF1NXTR; Sun,  6 Dec 2026 12:49:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 776D8405EF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796561397;
	b=d9n3cnQT8mp4L7dYGTXbWwi+lu1b72FkJH2I0nACmO2cMq5ESbzYwAoRzMtflGLSxCJu
	 9WPUx0dpFKkgO2URgSohYkKF2PerOk+xHaoDSsmnp4xAx6vKZo6lPGhblclM8Wu+ILhWi
	 jay3s2OyDlmlcVpICggoPw4CJVw5t3q/5anZG07DVBe9jXoPwTlWLAUiKD8WKaWI5W7Qt
	 BRWiAAJ1I06g0rfUFgDESerwcKTFaaRO+g76gymWarYKxIBAR6ZsO0nB2iEyDxt1QZLRU
	 T/bZT46gnjql/xBTQqcYj3caoTbrtPHN6phiIuyZXDMYNzrnQoL093cv3VE6YfBE84w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796561397;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=hSCeWtLe1iF+cJN7ONe/NedCavdQojfbAHzjH6fCYDs=;
	b=sBlL7pC/weIpcuQrZ/t/B0iBG69dfef4HdLeAjrJuNLtV5jSXdcroMsPGmx+kiR+MsqX
	 PVeyARD0kzPGr0rooy4TvBnUzNFQE4ht8ircmCbBfH+1ZQmYDQshZ37TuWyiRE72fErAm
	 7kWdLI7MUx2AqGIiaeDGA51ersUpVs5nG0w5GkRz5JqkibDdOFgmG4/9nZA5ljrntrhKY
	 TW3Nyfbllhk3HC/Uv5tLLKqGL1pHWbCq6V1PiEZmiQokQnYlO1JwDunCp0uUyUjRzIzIL
	 eA7CeY/KbVwSFaNP+QFH1rxcsI8R19XPkiiCkQMINBvtu1SleimbGv/5JM0lYS+o0Ug==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796561397;
	bh=hSCeWtLe1iF+cJN7ONe/NedCavdQojfbAHzjH6fCYDs=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=qELmjNLMZNPdfi/8lNOXcsgWSZTJ6Gfd93XQh2dFXexXN4PSOJGjTqm1/tErEHMpp
	 su6Ge8I/lRBGAXfIciMurBYc7pfCf0GIafiiWRCPwsZ8tI53mUd3e9+gpyX9rDXBU8
	 NKdW1gii6ijHG9Px8bSzHhSodDptKBG46nMuWoE6ie66I31kyGpXP2Qj10N6P3nQwt
	 vGEMLEXvugXZbYlXaKPNM0YNU0nqPfENT+CYHUKUEnCsN5Gwct6KYKhEvhsoTnEdoY
	 /OiLrW1fryaL6sNHzZ2MEfIIkRFFyWtGBJLEJZVwC7r9gftU0LAlJg51FX2P99B8I8
	 sRDxZwbTu4BBQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 776D8405EF;
	Sun,  6 Dec 2026 12:49:57 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 49F0E2FF
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 12:49:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2CE84400AF
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 12:49:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IF1v50EzJxxh for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 12:49:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 344444007C
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 344444007C
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 12:49:54 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id C82012C84B02;
 Sun, 06 Dec 2026 13:49:52 +0100 (CET)
Message-ID: <22703016-3e1f-4be8-99ae-dcaaaca2cf81@bubu1.eu>
Date: Sun, 6 Dec 2026 13:49:52 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 buildroot@buildroot.org
Cc: Joseph Kogut <joseph.kogut@gmail.com>
References: <20261206114027.1906567-1-giulio.benetti@benettiengineering.com>
 <6674e42d-d8c7-4853-ac4c-b96b3474ac20@bubu1.eu>
Content-Language: en-US
In-Reply-To: <6674e42d-d8c7-4853-ac4c-b96b3474ac20@bubu1.eu>
Subject: Re: [Buildroot] [PATCH] package/libnss: bump to version 3.135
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
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Why was "Claude Fable 5.2 <noreply@anthropic.com>" on the CC list of the 
patch here?

Marcus

On 12/6/26 13:22, Marcus Hoffmann via buildroot wrote:
> On 12/6/26 12:40, Giulio Benetti wrote:
>> For release note, see:
>> https://hg-edge.mozilla.org/projects/nss/file/NSS_3_135_RTM/doc/src/ 
>> releases/nss_3_135.md
>>
>> Assisted-by: Claude Fable 5.2 <noreply@anthropic.com>
>> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
>> ---
> Applied to master, thanks!
> Marcus
> _______________________________________________
> buildroot mailing list
> buildroot@buildroot.org
> https://lists.buildroot.org/mailman/listinfo/buildroot

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
