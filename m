Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3420C606A322
	for <buildroot@archiver.kernel.org>; Thu,  3 Dec 2026 04:32:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CrtWVadA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gvDsZVi8
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DC4A186CBC;
	Thu,  3 Dec 2026 04:32:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pcuJdiKqo8Vr; Thu,  3 Dec 2026 04:32:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 86849870B7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796272373;
	b=BS3LA2+eE4q/ebbC3YdrFkTleCW1Vgh0wezi3cNreTCwQYb1rFcjR2eSv+Vm+xhgRyl6
	 fSrOPaLXhKLu8UNU2+VPLIwrw5zAZL9Bp6IG2QzTGBp0RtToB/BmEj0gNFLosmJzed+MA
	 iqzo8SN2mHET5uWwJbHCyH5sHeND9/tvHjrR464nra6XQ+O0SwZH/1lb7ZnRHQ0BgfP/V
	 eEws98cOnyFpBivTVvGpJbmqv0fsou+VtqCgoSdyJlIqBHs7eiYtau9xw1rOt6dbCC7HS
	 mOKQ4qjPwC0wE/2rmRsfxYepsZioC0eiAnLSNEkQJMIe6zhWBCjKWqN8l8yfwWAKWyA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796272373;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:MIME-Version:To:From:Date:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=9/h7YJk29UbK1gT5l2HxoRXtExg9OpgKvAMqMjGczE4=;
	b=RsBWJnT+Q0iB+Mz3Eyw8hLJHdarKLuTMp/KZ++Lt7ZleVrqBzYXp9zL9MIoU+yS6Uurv
	 WXKvNIMr6tISBOaQe59QbAuvBxHFa/C9kB85qzAVxWtKULYfzgFPErJAV22pcaAg30fBp
	 kheZdB5TXeGPJehdz7Wkdd4QQUMMg5A13Vsx8SyY+5GRUoCsLL7gCZ1Bn5QnUb5Cc8vkZ
	 C0YWlxwXw6fBw7X/3WbqDcamtMJ1o0T80qyyIZtbn8pxT0FxMPOlpb/ha+2283Znfe+Xd
	 UxowXM41Wa5HT/AR/EagXe9XLLhx6/ov3wMNqrsHeyvky3gF05gaFJ5h2wt4i5ZOQ4A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796272373;
	bh=9/h7YJk29UbK1gT5l2HxoRXtExg9OpgKvAMqMjGczE4=;
	h=To:From:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=CrtWVadAckxCwHaC0ENNbsrG4n21wzA6d2fz04bQ/li/dE6JBoNL831TTbhB6oElZ
	 8mNjKNSXNZxUT50qB41ZI5Xv7rkPv1X6Vop4kNdafIPnxxQnA4xm6mhZUwoG8UXNl4
	 SL9eICfltbQmXXcHWR27okzk7tB6F7CPg+1dE5Um67vbEG59/laBxlR0mQ3Cc+De/o
	 4acIna+1/Qoiyks+o4Bx/ocISB6J8plB9/mVVP/dmVtK1hPELWMM8ItU9vHztiy9tI
	 pbsuqZFKtPB1ZD34WVmavRlmYjl6ZqV30Lw1U9cLitnTS/cMY4U0d8bJc7yJbehcPJ
	 bkVZIUdT3knSA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 86849870B7;
	Thu,  3 Dec 2026 04:32:53 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C7E4F40D
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 04:32:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id AE16141BF1
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 04:32:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AuH4lc7ZpfYq for <buildroot@buildroot.org>;
 Thu,  3 Dec 2026 04:32:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 39D3341A51
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::434"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com;
 envelope-from=buildroot.notifications@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=gvDsZVi8
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com
 [IPv6:2a00:1450:4864:20::434])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 39D3341A51
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 04:32:48 +0000 (UTC)
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-4a9be758734so8836233f8f.1
 for <buildroot@buildroot.org>; Wed, 02 Dec 2026 20:32:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796272366; x=1796877166; darn=buildroot.org;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=cGaohEUD9JFcjRN1gFCbO5UuPo234woMcPyEx/xmMLU=;
 b=gvDsZVi8LeEruT9tLEt6SebMblu+MjpXuxenW7IZOK8uMVbitWwoWySSzs4qZ4fHLG
 256ITmY6DegHV8jIQTD0xZ4uP0aTP5J19ox/HMG9NIgoBxDyZc6DCOuhwJsl7b7UK9Ev
 smGaBPi8X2w/nCQwYPTSX2OBQBBlYiHGXyFAa077Ttdwozti/X+Td0RzJ+8qUjNDladU
 4UWUbFFeDWLPDR8NryleNZZ4DttysYmxxOAbpIVK/BFjYzxj9+fNVz6uYtMNbjdCMytx
 TgIH03X5SAkF9cWGz4Ezc2RsVdrUS4zz1aZfnhlC5B0K7ypc8iFQaDUwfYSwh8xKhn52
 bwcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796272366; x=1796877166;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=cGaohEUD9JFcjRN1gFCbO5UuPo234woMcPyEx/xmMLU=;
 b=WBlNKLKX1132xj1Bc4NbSL/+7xy0vGmiqBMqD77etdnKxYOetmiCM0pV7Ch9n1INlK
 eoRqmP9rhBvtTTgwAYhXVEGzvmDpp6nWaQUH7GEWsFPww2AvSmyiy8yT2M2j6klKKSq9
 E/6LVehOIoTyQxWeVNgVGLCFiHsubJSc5k2HsJ5Ftk3AnthYpooozE0czpVOdtTa+qeX
 ZaNKsixuEQFT81Ibfvjz5hkQkc+FqOLOzTOUprqukptkkU2+U1/nICZcG3MTGfkKLKqN
 HJRKixsGfc6ugcBs5xopzlNipF9GmK5iRJVJXI+Rg/rOz48ZgOMPzWa9O4t6mcdsj5Fq
 DRtg==
X-Gm-Message-State: APuU4Z9Xc0Dii7gR9ByZsAdKbhD5PNgAQctLKkT+hTzAH42iDJyBAyPZ
 LiEBLYQU1mNWy+kASZsayjObCKcc64gisYal25ytG72MW/U7eqxm0JvlrWSkHXAa
X-Gm-Gg: AZFdTZcTj8COyvjD52SGqJQo6PERW7Rx7W5pErydyglcxWyz84eaXHopw3GpUrCZ5KX
 un0XCKQ4HF7Vrnvfoxk9Dj/AenqBBDa9ygofpcWRUf3lSj/EwarzLaXvt1RbPQQ7KOxu/DgXhp9
 8yvH/Izk68icusRb7Rnc0Q1nuo20JChXLkZg2v1LyRpHgX8j+Jgc1iss0EP/KxbTs7Tctq54JsH
 ecolypuhGeLAFQHgLI7A2gMEA2x5I5b9V+bP3O0CQIqPuJBvjVTmbzsIagjauCa2mGlVX+l5N+i
 lqhpXh8mwBfrEvb09+9ywkiWdZhrUP+4/55aeXpkH5ugFXQJxeqT6cMbuhouPOzGmZwKamcUmuC
 /807RV42RmPOMfaWZU4+MqFLW8Ul2Sr76JUpf+b8Ae/j66mYGn/mSY2zZxN4CV18ABm2kuiAkCP
 kGz5qV75LvpBpYQ2xSYXunlgj9DMfuFUnREpHPbJ5TW99Md+OnTfFVg1kh8OjPfT78sYXhN6onN
 j4Y/CGV6Z9CQeAQxeW+x1ygu4Ow8cK0Zh0JiQeNcLvnVOcEqoSCY65DnOTAr1/+z2SdwUO/v7k5
 n3XJKXvmI8EiXaRO1r+ISf5woWvumXJm
X-Received: by 2002:a5d:64c6:0:b0:4a5:1789:90fe with SMTP id
 ffacd0b85a97d-4abb19c1749mr84627763f8f.32.1796272366239; 
 Wed, 02 Dec 2026 20:32:46 -0800 (PST)
Received: from [138.201.205.61] ([2a01:4f8:173:1526::2])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ce93f4c487sm3231316f8f.50.2026.12.02.20.32.45
 for <buildroot@buildroot.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:32:45 -0800 (PST)
Message-ID: <6b10f0ed.09bbf493.22df48.85af@mx.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
To: buildroot@buildroot.org
From: Buildroot Notifications <buildroot.notifications@gmail.com>
Date: Thu, 03 Dec 2026 04:32:45 -0000
Subject: [Buildroot] [autobuild.buildroot.org] Daily results for 2026-12-02
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=0.2 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

Autobuild statistics for 2026-12-02
===================================

      branch |  OK | NOK | TIM | TOT |
  2025.02.x  |  6  |  4  |  0  | 10  |
  2026.08.x  |  4  |  6  |  0  | 10  |
    master   | 29  | 38  |  0  | 67  |
     next    |  1  |  7  |  0  |  8  |

Classification of failures by reason for master
-----------------------------------------------

          host-xfsprogs-6.19.0 | 3 
raw2rgbpnm-f28b903ca63b4c22... | 3 
               tcf-agent-1.8.0 | 3 
              host-rust-1.99.1 | 2 
                    lua-ev-1.5 | 2 
                       unknown | 2 
                     acl-2.4.0 | 1 
afboot-stm32-3566acd582e553... | 1 
             batman-adv-2025.4 | 1 
                  chawan-0.5.1 | 1 
        edk2-edk2-stable202608 | 1 
              execline-2.9.6.1 | 1 
                flannel-0.26.0 | 1 
                  gnupg-1.4.23 | 1 
hare-dbus-e9a89f8bc5ce783fa... | 1 
             host-libbpf-1.6.2 | 1 
 host-python-calver-2025.10.20 | 1 
            igd2-for-linux-2.2 | 1 
                  libbpf-1.6.2 | 1 
               libglib2-2.90.1 | 1 
           libtraceevent-1.9.1 | 1 
           libwebsockets-5.1.0 | 1 
                 mdevd-0.1.6.5 | 1 
             open62541-v1.5.10 | 1 
               python3-3.14.10 | 1 
rtmpdump-6f6bb1353fc84f4cc3... | 1 
                 systemd-262.2 | 1 
uclibc-ng-test-132c6134d691... | 1 
                  xxhash-0.8.4 | 1 


Detail of failures for master
-----------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
   x86_64    |           acl-2.4.0            | NOK | https://autobuild.buildroot.org/results/91a2fa77f83e5c2f03dbc3265370543f01cc0ce2 |     
    arm      | afboot-stm32-3566acd582e553... | NOK | https://autobuild.buildroot.org/results/056210aa0c4a884cfbeeb8746b90a85f6af5593f |     
   x86_64    |       batman-adv-2025.4        | NOK | https://autobuild.buildroot.org/results/3b12ab8b340ea7f699b0d68fd485551e69a0da1f |     
powerpc64le  |          chawan-0.5.1          | NOK | https://autobuild.buildroot.org/results/73a212e0e9d87d2eef799f4dd622b9f994b7ee22 |     
    i686     |     edk2-edk2-stable202608     | NOK | https://autobuild.buildroot.org/results/68960a3aed47de65758654bc4b1229f1ccc0d835 |     
  mips64el   |        execline-2.9.6.1        | NOK | https://autobuild.buildroot.org/results/26c2d381a7cc9abcdc66fd54251dec13aceb93f6 |     
    i686     |         flannel-0.26.0         | NOK | https://autobuild.buildroot.org/results/9b9f7f42a45b1cbfd24bcc6a721948340ed08474 |     
    hppa     |          gnupg-1.4.23          | NOK | https://autobuild.buildroot.org/results/c0867ca9cffd208d079affa8710436ccf67138c5 | ORPH
   x86_64    | hare-dbus-e9a89f8bc5ce783fa... | NOK | https://autobuild.buildroot.org/results/1c7fc16837c3fac9d460d59b44587570f5417ab4 |     
    i686     |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/8cd006e90462002c2820ec445296b7d26f61fe2e |     
  powerpc    | host-python-calver-2025.10.20  | NOK | https://autobuild.buildroot.org/results/c7c5916dd68e486217036df44d01656a1889bc20 |     
   x86_64    |        host-rust-1.99.1        | NOK | https://autobuild.buildroot.org/results/458d784ac5fb44ceb5f5d353859fe45fe1daade2 |     
   x86_64    |        host-rust-1.99.1        | NOK | https://autobuild.buildroot.org/results/417181402cb75a56eb7893ec2e5ef1604bd1dab0 |     
   x86_64    |      host-xfsprogs-6.19.0      | NOK | https://autobuild.buildroot.org/results/5b9784ae5aaa084a6cc97e850898d53393932ef5 | ORPH
    i686     |      host-xfsprogs-6.19.0      | NOK | https://autobuild.buildroot.org/results/86697ad41a8d0b778df1b44f07d3662a4ce2b546 | ORPH
    arm      |      host-xfsprogs-6.19.0      | NOK | https://autobuild.buildroot.org/results/24811003ad7ba842010809d873e4de9fc9921644 | ORPH
    mips     |       igd2-for-linux-2.2       | NOK | https://autobuild.buildroot.org/results/6a99fc124d410f01c7f8b40ca53b15820ecf9a61 |     
  aarch64    |          libbpf-1.6.2          | NOK | https://autobuild.buildroot.org/results/286a7fe3424cf8b05536c1b87d7a55012fbf4610 |     
   x86_64    |        libglib2-2.90.1         | NOK | https://autobuild.buildroot.org/results/2dd8c5fe55884b44acb4871e17189312f0e7207b |     
   x86_64    |      libtraceevent-1.9.1       | NOK | https://autobuild.buildroot.org/results/a4763607bff572bfb2685c483c96710af31d5673 |     
    arm      |      libwebsockets-5.1.0       | NOK | https://autobuild.buildroot.org/results/a228694e7c34bb2db6b5e6fdd3e6f5263154400c |     
   x86_64    |           lua-ev-1.5           | NOK | https://autobuild.buildroot.org/results/43a493bed38e5f2929fde2fefad805866333e20d |     
   s390x     |           lua-ev-1.5           | NOK | https://autobuild.buildroot.org/results/e62963f881e1186a97c7403a5c8be991b228a993 |     
    i686     |         mdevd-0.1.6.5          | NOK | https://autobuild.buildroot.org/results/58af0ae20651ed236652819789bf2c63ef7dd467 |     
   x86_64    |       open62541-v1.5.10        | NOK | https://autobuild.buildroot.org/results/99dd08e0aa565533f7280e7f681ad3953059b9b1 | ORPH
   x86_64    |        python3-3.14.10         | NOK | https://autobuild.buildroot.org/results/3c028c158284a1d644bff931ae8946ca18633235 |     
   sh4aeb    | raw2rgbpnm-f28b903ca63b4c22... | NOK | https://autobuild.buildroot.org/results/a0ef1a17b64bc9069087fd7f870f503672342358 |     
    i686     | raw2rgbpnm-f28b903ca63b4c22... | NOK | https://autobuild.buildroot.org/results/9541562e158c51a5e5339fb890ea3dc4a5bf889b |     
    i686     | raw2rgbpnm-f28b903ca63b4c22... | NOK | https://autobuild.buildroot.org/results/10804a4b8f8df91e77ce07468106dc92ad8f42d8 |     
    i686     | rtmpdump-6f6bb1353fc84f4cc3... | NOK | https://autobuild.buildroot.org/results/b89520373b7b8fb9bdb24d2d07ca827b916cf20c |     
  aarch64    |         systemd-262.2          | NOK | https://autobuild.buildroot.org/results/d74e592df16a977fc6ec5e78e0154c7cfd4d75ba |     
powerpc64le  |        tcf-agent-1.8.0         | NOK | https://autobuild.buildroot.org/results/d36576a515b9101b96bf76e361fcd20e45ca529a |     
   x86_64    |        tcf-agent-1.8.0         | NOK | https://autobuild.buildroot.org/results/c45966841c35929de4c41ed49a074c960c4e081b |     
powerpc64le  |        tcf-agent-1.8.0         | NOK | https://autobuild.buildroot.org/results/13566efeb4ef7e0319d6dff4452893df664d9f21 |     
    arm      | uclibc-ng-test-132c6134d691... | NOK | https://autobuild.buildroot.org/results/09b41fb1aca5c91c11b6dc5fb59259637b39e4b4 |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/8bf39a9b251eab344476a0279e9b8a8bae27a117 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/8c82d64223aee3ee44e5ba0fafbe58baceb1fec0 |     
  aarch64    |          xxhash-0.8.4          | NOK | https://autobuild.buildroot.org/results/2f5da23b771ccea3ad97a5c5bb64dd37c12a5e32 | ORPH


Classification of failures by reason for next
---------------------------------------------

                  chawan-0.5.2 | 1 
             glibmm2_66-2.66.8 | 1 
    host-mender-artifact-4.4.2 | 1 
 ibm-sw-tpm2-rev183-2026-08-26 | 1 
                    php-8.5.12 | 1 
python-remi-2022.7.27-37-g1... | 1 
          usb_modeswitch-2.6.2 | 1 


Detail of failures for next
---------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
   sh4eb     |          chawan-0.5.2          | NOK | https://autobuild.buildroot.org/results/a8dd8b839a472260d1a3b57d920d4ae940a95638 |     
    arm      |       glibmm2_66-2.66.8        | NOK | https://autobuild.buildroot.org/results/8bb5f36982d0cef3f3ce91b09346767e6ee81d7e |     
  mips64el   |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/d1dd2313424f415fa01948e6eddcc3ee05592547 |     
  mips64el   | ibm-sw-tpm2-rev183-2026-08-26  | NOK | https://autobuild.buildroot.org/results/f73ca7a9cdfe1b0e0d1b38ae3415c5c06f211ab9 |     
    hppa     |           php-8.5.12           | NOK | https://autobuild.buildroot.org/results/4c9988ec27aaedb4cc3338ff77942f806fc6294f |     
    i686     | python-remi-2022.7.27-37-g1... | NOK | https://autobuild.buildroot.org/results/e3ab5b5226d54a9eb4f027ab604953ea8936743b |     
    i686     |      usb_modeswitch-2.6.2      | NOK | https://autobuild.buildroot.org/results/f34286e37da600c227abb6dbccaa705ed348c299 | ORPH


Classification of failures by reason for 2026.08.x
--------------------------------------------------

          cloudflared-2026.6.1 | 1 
              host-rust-1.97.1 | 1 
             matchbox-lib-1.14 | 1 
package/python-scipy/python... | 1 
                petitboot-1.15 | 1 
                       unknown | 1 


Detail of failures for 2026.08.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
  riscv64    |      cloudflared-2026.6.1      | NOK | https://autobuild.buildroot.org/results/3e4861ec3d101a314c1c0486b04b228c9e8194e6 |     
   x86_64    |        host-rust-1.97.1        | NOK | https://autobuild.buildroot.org/results/719bac133d6de572d7acf15622c351ef6c64cc24 |     
powerpc64le  |       matchbox-lib-1.14        | NOK | https://autobuild.buildroot.org/results/0b6e97a71fb37316ec59418edb49da92011d8bf7 | ORPH
    i686     | package/python-scipy/python... | NOK | https://autobuild.buildroot.org/results/f74225170c4233bdc9c674b2c4f6a0ac9383cde9 |     
  mips64el   |         petitboot-1.15         | NOK | https://autobuild.buildroot.org/results/c4850cb7e257444302d812db95727ba47fb15d6c |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/c4192c2c21f49e715e7eedbd520d2f3cc6b30e5a |     


Classification of failures by reason for 2025.02.x
--------------------------------------------------

            host-skopeo-1.18.0 | 1 
     kvm-unit-tests-2024-01-08 | 1 
                linux-6.12.119 | 1 
                    wipe-2.3.1 | 1 


Detail of failures for 2025.02.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
   x86_64    |       host-skopeo-1.18.0       | NOK | https://autobuild.buildroot.org/results/b029b1c7c7270f8829330e4d500dcce4ee66311f |     
    i686     |   kvm-unit-tests-2024-01-08    | NOK | https://autobuild.buildroot.org/results/3d0d89ebfd7cb46320c450970b947b552f0ad5a5 |     
powerpc64le  |         linux-6.12.119         | NOK | https://autobuild.buildroot.org/results/c29f4006a63813d0572271184700ceab487154fc | ORPH
   arceb     |           wipe-2.3.1           | NOK | https://autobuild.buildroot.org/results/ba7f790be30695a06db1b2435cbeca42ae0a776b | ORPH



-- 
https://autobuild.buildroot.org
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
