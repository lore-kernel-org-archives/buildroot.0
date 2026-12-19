Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17445606A32D
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 04:29:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OiJoG4N7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JjRhJhqC
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DDF7940EC7;
	Sat, 19 Dec 2026 04:29:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HGwNLEauKtdx; Sat, 19 Dec 2026 04:29:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 65AAE40EE6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797654575;
	b=M8kLZFhwINScW526b24vWvaIe9z7wXrH/knx2As2Qx4yrHOvfwFnAJWBKbbY/FWOs4S9
	 tDsPOpn4LtPMLCcz2ZLSLjwU36gGfUquZwcI/NwZC5P6mMi6tcUh80sdXHV/8I8XVybWB
	 ykNc1AFqNunZxBcLZq0NksU72guPC0bQLi04+WIwriD6HyIL5Iw7HrR4qDXP/W1TXwqJp
	 9X+RsnMCg/VZGsoRGAfTqYNVQTJ8fw8H8iDrNLnnu+3cR45M6qpWomWY/vUhZdQr2ESOj
	 005tw5W6upOeOyTw2sykXcC0z4466Koi+/wxMlIuQaxnzFOVCmIFEf71AfjZNTgB3+g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797654575;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:MIME-Version:To:From:Date:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=waFRcWLRj9LGpmvHWGDTRuHqWzLQb1CtTiP9Jh3MoiA=;
	b=g4we03KSuprRlsNlboe/k3/B3is+aRaPPw8ZPzvHu/6WHwF+92E7YfXQITabY7V7DhMu
	 3e1bMGUcfDFrY6UnG4W6LOXteP2km2p54hCUif8dh1dU/gE0tHoZkC1QCxR4KWo0wdeSq
	 b1Kw00qet2lPfgMbhpq1vLlRM33W6rk7irF6fkCJ/4DvX2WnQ7jniH8yeJTIGfwmKBNZI
	 O2gWmm+ISiU9jVHchxKfc6bo3DMW4Zg4ceDtoce2YesIoDTwURsgg18wO6s2blPrrQTrl
	 Dqb9YsGTXtICM90q0YjVI3ai7VO1bebNU+pEUTcC5rYEgxVa26DJyjffHMZ53f/mGYQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JjRhJhqC;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797654575;
	bh=waFRcWLRj9LGpmvHWGDTRuHqWzLQb1CtTiP9Jh3MoiA=;
	h=To:From:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=OiJoG4N7jOWjw82EwZtkzey0Qn9Rb0d0Ezz40lbeIXeAI3jqumskOHl0FQCm94VBQ
	 0JhQt/SPFbtODH0PssZ720uhTjumNQUmwlRJYcbbhrTZMcfH2EOTCr0k9aUwd2I/xD
	 LhvQyyVjFpFGKURzMx3do+4IqjZEJlFlNHJeSlQ+zg3dk+8++cJr+swkJwSjBC1kEH
	 vsMQ7vxlhGkOmct0yF6rWwkWtCAqMyzM3YVGcAg4Q0vlo02lY9rtI96k23XLEtsxRK
	 yr/uP5Ta7YI8UDnB8L1BIq+8mtkCshBfXeemXomINt8tJoGiKy9f6OlcsHrIvC92tU
	 1l0pgjhvTd4Lw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 65AAE40EE6;
	Sat, 19 Dec 2026 04:29:35 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5648F30A
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 04:29:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4805440EE6
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 04:29:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FIsP85GEPaEY for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 04:29:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 90C4F40CA0
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com;
 envelope-from=buildroot.notifications@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=JjRhJhqC
Received: from mail-wr1-x42e.google.com (mail-wr1-x42e.google.com
 [IPv6:2a00:1450:4864:20::42e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 90C4F40CA0
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 04:29:29 +0000 (UTC)
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-4a5024b3c28so782615f8f.0
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 20:29:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797654567; x=1798259367; darn=buildroot.org;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=pr2CLGXG/LCdUNfdHcySOjucYxgeYE/SynHuGYuuZPE=;
 b=JjRhJhqC7GyX751U2oqlBV7VZCfFlWHojcDTzTTcvG6+N+B94mIkiRwTNe/RU8sl7f
 yWwoGgaUa8qSrQyTkKqyftEk1j+F4Lpn96HMFXTuQLhFlI/Oc6d6gOTGT1k9zuhw0TcK
 sb7nLyK93vR+KlGTCPqVFsAFoD0FS3DMaIyj2BMlBlEIvLARPQI0CtGQJAdv7ose91U6
 MEn2SycrFTD5sUXZ0D3W9DCph0wQO9j+jSaxgpTqdITLEFG9OL2/0Zh10ulJ0dT2D/Gm
 aqaTwK3GENYUBYNzRd9pjqQk2PMIo14fxNg5K8+wg0f3U7FRarXoVvNW4AlqVVz8rr4p
 rq9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797654567; x=1798259367;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=pr2CLGXG/LCdUNfdHcySOjucYxgeYE/SynHuGYuuZPE=;
 b=ZmbpK8EC67nXyifNuoMAIpFIor8qK2sMHT9Po5VWxs8RIb/eJLcWLMXaXhLYvflf4B
 0vHaebsBs75VAR2bAAgtqiFVTQPC/+3+88mu6FlJCk1/TFwikbytc+qy8VZ5niGwj2qw
 LXrklIOEZYftraIFSfRG1muDVu9e1ccYS7R+G19vPlT9JAFrYERJiJqoF69uU2jA8TeI
 Vck519+wyBeRZEvJT3sXg2iGskL5i57Inrd3yRJFl8Z0l/Fbhi1auSMc9j3PhXNZxyG6
 fRRgsys7h1AEiTB5vpGEpwDiwkrgv34naWgrofsf2kmQArfKBYzz4Wb2a2ONtMdaCwF1
 xNEQ==
X-Gm-Message-State: AB4q+uE3EBySKQxCoRnPlFIHednCkp7p3warKVvy+RL73z43lTDaszxj
 LT/PY284+LEEk4yC5McOEHrk6NaoiNS6BKtEY+7Oq1abjHwtcTuIjcym2dgRO9ap
X-Gm-Gg: AZFdTZdcEWiasfDkep0R0w0R1VTrl++dqRlg3pmYx6WV6m5ujnZXf+KpO9xP6W1boBk
 F3OZ+vVopTwar7AKJGUWoltjmlaV3TziCfy+0fYFFfI5Fhg0opXsDcpFdxo2PwLp5JmYKzqafbo
 clEM3j2Fp5k+PWuTKWAzjXZOkkwWp3IHaG7FOeS5+O2DQ10+mHB69QCsGKbPRQqEm3SxXJGvc/i
 kF3tbu2lr5JECSm+TiXkY/ibtwQ21a+mrshBK1nd0a5gp9yvxhfDjbhn4M0oGi34l+BIOx8/NLk
 Tm9+O10yFZAkqEkdUu8fnFr+2B0FRsKXEU5/QCtPrt4NhpoWcnUmx5o5mYidIOvfIo/fIguwSiV
 scVcUWSqw2w8qgi78T7EX0/Sm0WmHWZyxSUeOoLET8hMFrKXJwHXagJYDgn34jNNLfjVU/KkRhW
 3wFR+2fVowGEAm6xtOIrjF72OUYUsKd1sa+KgZhZNrh8wzeKFfwpkTBw/WegoAcdi4+o8B+sfpl
 KP4AXFFRAR9OgThD48WyF5eHySggNvZ+gL3MWnUxq1FhF7s38LS5tdbT950jbCwtOV81i2y9HGy
 5qV18wLwQfsOhweCnqDr1rRZQvc+6AkDO8xfA6aCRPUccDqD1pWWKv8=
X-Received: by 2002:adf:f6c6:0:b0:4a7:1fca:e537 with SMTP id
 ffacd0b85a97d-4eee17f422bmr614075f8f.9.1797654566994; 
 Fri, 18 Dec 2026 20:29:26 -0800 (PST)
Received: from [138.201.205.61] ([2a01:4f8:173:1526::2])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eeddd15306sm1026510f8f.3.2026.12.18.20.29.26
 for <buildroot@buildroot.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 20:29:26 -0800 (PST)
Message-ID: <6b260826.5a7bf041.141bcf.61d3@mx.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
To: buildroot@buildroot.org
From: Buildroot Notifications <buildroot.notifications@gmail.com>
Date: Sat, 19 Dec 2026 04:29:26 -0000
Subject: [Buildroot] [autobuild.buildroot.org] Daily results for 2026-12-18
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
X-Spam-Status: No, score=-0.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

Autobuild statistics for 2026-12-18
===================================

      branch |  OK | NOK | TIM | TOT |
  2025.02.x  |  5  |  8  |  0  | 13  |
  2026.08.x  |  5  |  3  |  0  |  8  |
  2026.11.x  |  5  |  6  |  0  | 11  |
    master   | 24  | 69  |  1  | 94  |

Classification of failures by reason for master
-----------------------------------------------

                       unknown | 6 
            host-crudini-0.9.6 | 4 
       host-python-uswid-0.6.0 | 4 
             host-libbpf-1.6.2 | 3 
   host-python-httplib2-0.32.1 | 3 
        python-asttokens-3.0.2 | 3 
                 dovecot-2.4.5 | 2 
host-google-breakpad-f49c2f... | 2 
            host-mfgtools-0.02 | 2 
       host-python-tftpy-0.8.7 | 2 
    python-async-timeout-5.0.1 | 2 
                  boinc-8.2.11 | 1 
                        chawan | 1 
                   dbus-1.16.6 | 1 
        edk2-edk2-stable202608 | 1 
google-breakpad-f49c2f1a202... | 1 
    host-mender-artifact-4.4.2 | 1 
                host-tcl-9.0.3 | 1 
          host-xfsprogs-6.19.0 | 1 
libesmtp-v1.1.0-14-g335ee8d... | 1 
               libglib2-2.90.2 | 1 
            libmemcached-1.1.4 | 1 
             libucontext-1.3.3 | 1 
                 libwpe-1.16.3 | 1 
             libxmlsec1-1.3.13 | 1 
                 linux-6.6.165 | 1 
        linux-headers-5.15.227 | 1 
             lirc-tools-0.10.2 | 1 
              llama-cpp-b10702 | 1 
        ltp-testsuite-20260930 | 1 
           lttng-libust-2.16.0 | 1 
               madplay-0.15.2b | 1 
          ncurses-6.6-20251231 | 1 
                netbird-0.81.5 | 1 
           oath-toolkit-2.6.14 | 1 
             open62541-v1.5.10 | 1 
                   openrc-0.56 | 1 
               pax-utils-1.3.7 | 1 
                         pcre2 | 1 
                  pdmenu-1.3.6 | 1 
                   perl-5.44.0 | 1 
        python-aiohttp-sse-3.0 | 1 
         python-dateutil-2.9.0 | 1 
raw2rgbpnm-f28b903ca63b4c22... | 1 
                rdma-core-62.0 | 1 
                 rtl_433-25.12 | 1 
                safeclib-3.9.1 | 1 
                 uclibc-1.0.60 | 1 


Detail of failures for master
-----------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
    i686     |          boinc-8.2.11          | NOK | https://autobuild.buildroot.org/results/7948860c65e314e2477fa33d226ba4e633be6c67 |     
  mips64el   |             chawan             | NOK | https://autobuild.buildroot.org/results/9710e54d9fc06bd1458d318a4c9dd13ff42a6f76 |     
   sparc     |          dbus-1.16.6           | NOK | https://autobuild.buildroot.org/results/f13197fb0222faebfff8bdce0be791019e19a43d | ORPH
  mips64el   |         dovecot-2.4.5          | NOK | https://autobuild.buildroot.org/results/372c53173625dec94390f9b8fc3e289148bb88d2 |     
powerpc64le  |         dovecot-2.4.5          | NOK | https://autobuild.buildroot.org/results/8dd33aac4b71a8b202aed9c110762a2cb5d8e2ea |     
   x86_64    |     edk2-edk2-stable202608     | NOK | https://autobuild.buildroot.org/results/38d2b540fc76998a2b2dc525d35fce71a6d5e5ea |     
  aarch64    | google-breakpad-f49c2f1a202... | NOK | https://autobuild.buildroot.org/results/2cc09d6d7b9435a9a948c09ddd9575325df13bba |     
    i686     |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/12ec306c028d349f625fec3fb3bdab0cd27a6cfd |     
  mips64el   |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/37c143b5214d8d3731b5db36f6f387b06dc5819b |     
powerpc64le  |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/6b9ef8a9cc49d6a49bcf1a187d2049c17522954b |     
   x86_64    |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/14ba3d416e689cb2c1084083830012b7493a27e0 |     
  aarch64    | host-google-breakpad-f49c2f... | NOK | https://autobuild.buildroot.org/results/ef9de2d79ca7257c8eb9b3cbc3f73395e7a1d69a |     
  aarch64    | host-google-breakpad-f49c2f... | NOK | https://autobuild.buildroot.org/results/6b11f7f027b74a97c2a5e365eb4975c6093de081 |     
    arm      |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/43b72dd692c2e8a3e8414ac57f0c64b1b3e1759c |     
  aarch64    |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/32092962a5d535aa8b109acacc6dc1f16f2133c5 |     
   x86_64    |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/c6098931bf31ea692ecdbe695acd3f1302ad0e7f |     
  mips64el   |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/c140a820514656704dfafa0c9728921c39884e61 |     
    arm      |       host-mfgtools-0.02       | NOK | https://autobuild.buildroot.org/results/55792119de38b69e428c5cb3e5ca7eb5003ef530 |     
    arm      |       host-mfgtools-0.02       | NOK | https://autobuild.buildroot.org/results/375c4ce92ece80d167f8e297f605a517ad46ba17 |     
    arm      |  host-python-httplib2-0.32.1   | NOK | https://autobuild.buildroot.org/results/833e9935ab54c59f053de7156f31b353a852caf3 |     
  riscv64    |  host-python-httplib2-0.32.1   | NOK | https://autobuild.buildroot.org/results/d07901c1f8b887bb10380b976b6e5431d59e5b5f |     
  aarch64    |  host-python-httplib2-0.32.1   | NOK | https://autobuild.buildroot.org/results/41985ae7d4ab171b8962e454705fa5beb99aaa12 |     
powerpc64le  |    host-python-tftpy-0.8.7     | NOK | https://autobuild.buildroot.org/results/92f476b7d5a6054ebc62e1b35423d8052c2183c5 |     
powerpc64le  |    host-python-tftpy-0.8.7     | NOK | https://autobuild.buildroot.org/results/0ea032eff15521542418c3214e610d247b110b30 |     
    i686     |    host-python-uswid-0.6.0     | NOK | https://autobuild.buildroot.org/results/1403017409dd922b5e7dc62128cd5cf6a6cfef30 |     
   x86_64    |    host-python-uswid-0.6.0     | NOK | https://autobuild.buildroot.org/results/6804a6747da433c9ecad1decda1dc8f0c62ba83a |     
   x86_64    |    host-python-uswid-0.6.0     | NOK | https://autobuild.buildroot.org/results/f123ac9edb337774cca4202be2a6f9749f43af3a |     
    i686     |    host-python-uswid-0.6.0     | NOK | https://autobuild.buildroot.org/results/d73fd898befed4515c66a01814c8018e242abef4 |     
powerpc64le  |         host-tcl-9.0.3         | NOK | https://autobuild.buildroot.org/results/d86bbadfd7d2f1db81f73c02223ea31f504e22ab | ORPH
powerpc64le  |      host-xfsprogs-6.19.0      | NOK | https://autobuild.buildroot.org/results/850a92a53dd6529f5d1679e8dce9c6ce27d51e76 | ORPH
    arm      | libesmtp-v1.1.0-14-g335ee8d... | NOK | https://autobuild.buildroot.org/results/4863ee51a7349ef10cb389b26ab2761d8fb84de8 | ORPH
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/400e83c94f763a041f6728ba17c786700accca03 |     
   xtensa    |       libmemcached-1.1.4       | NOK | https://autobuild.buildroot.org/results/5712bca9275db3e991de389e5355ff7ce0e15a7f | ORPH
powerpc64le  |       libucontext-1.3.3        | NOK | https://autobuild.buildroot.org/results/227f3cf3494aa6a10c77f677f55ec412a4da8be3 |     
  aarch64    |         libwpe-1.16.3          | NOK | https://autobuild.buildroot.org/results/a325c8437e9d16acc1c98935107719fa1d4fa669 |     
powerpc64le  |       libxmlsec1-1.3.13        | NOK | https://autobuild.buildroot.org/results/085efc08ca15edbb90d50ada34afc541e8b9f835 |     
powerpc64le  |         linux-6.6.165          | NOK | https://autobuild.buildroot.org/results/151e817df224d34e8d73523ce2c4170aa88b04de | ORPH
   x86_64    |     linux-headers-5.15.227     | NOK | https://autobuild.buildroot.org/results/ccf98b35bf94351b6cc98e595d1d9fab8954e7ce | ORPH
powerpc64le  |       lirc-tools-0.10.2        | NOK | https://autobuild.buildroot.org/results/8119375a11701977b1be68f313b1909fa1fcf8a6 | ORPH
  aarch64    |        llama-cpp-b10702        | NOK | https://autobuild.buildroot.org/results/1760eb85232f59243694663fefdc16b1efa584f3 |     
   x86_64    |     ltp-testsuite-20260930     | NOK | https://autobuild.buildroot.org/results/ab192999f75319dd36d298c0b02fa3734a6988fa |     
  sparc64    |      lttng-libust-2.16.0       | NOK | https://autobuild.buildroot.org/results/ae8e13004f25c7cf2e9c0fbac4781f653e912fa9 |     
  riscv64    |        madplay-0.15.2b         | NOK | https://autobuild.buildroot.org/results/03730e593cd1a08124e192971e63c5686b3c7620 | ORPH
    arm      |      ncurses-6.6-20251231      | NOK | https://autobuild.buildroot.org/results/f36d887f225fac2a192d64b4a70412256490eb8c | ORPH
    arm      |         netbird-0.81.5         | NOK | https://autobuild.buildroot.org/results/66c3d9e5aba9c4db7bd7fe78943a5216ff1fd538 |     
   x86_64    |      oath-toolkit-2.6.14       | NOK | https://autobuild.buildroot.org/results/80417fd62e49ed2a903c9429ef14f47e70c18d10 |     
    i686     |       open62541-v1.5.10        | NOK | https://autobuild.buildroot.org/results/4b8f0987a507e0fb82b716f75a5a3d25470a6e14 | ORPH
  aarch64    |          openrc-0.56           | NOK | https://autobuild.buildroot.org/results/7d4aa713ef2aafeabb06d923959450e4d2051dc5 |     
  mips64el   |        pax-utils-1.3.7         | NOK | https://autobuild.buildroot.org/results/a379d83749ebaf9b7dea0402ce2b44e8f116099a | ORPH
  mips64el   |             pcre2              | TIM | https://autobuild.buildroot.org/results/00fc418295bdcebba5c9c253cb6d94cc1eff307a |     
powerpc64le  |          pdmenu-1.3.6          | NOK | https://autobuild.buildroot.org/results/000938c695cf518a9708085e4f4c9a24566c79ef |     
   x86_64    |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/23bc7d3e1f5564485c4ba09d8d13c0762c2b611d |     
    i686     |     python-aiohttp-sse-3.0     | NOK | https://autobuild.buildroot.org/results/d0ebfb700e70b158f81fb10c70b4f64c4225e5e7 |     
powerpc64le  |     python-asttokens-3.0.2     | NOK | https://autobuild.buildroot.org/results/f747bf0db6679890534f517e70346530694e325f |     
    arm      |     python-asttokens-3.0.2     | NOK | https://autobuild.buildroot.org/results/919c49c1186409d0e85994f41f92196006067a28 |     
    i686     |     python-asttokens-3.0.2     | NOK | https://autobuild.buildroot.org/results/2c4d535593efe178b180f539acfed295de7c12ec |     
   x86_64    |   python-async-timeout-5.0.1   | NOK | https://autobuild.buildroot.org/results/98f0d579dd3a0c45b946ed2965a397384e1ebe2f |     
  mips64el   |   python-async-timeout-5.0.1   | NOK | https://autobuild.buildroot.org/results/3112df8792a640120ada6157ec91da1f2b65fe82 |     
  mips64el   |     python-dateutil-2.9.0      | NOK | https://autobuild.buildroot.org/results/146bf5eb038f01e28b1cf818b8146170c2c742e4 |     
  mips64el   | raw2rgbpnm-f28b903ca63b4c22... | NOK | https://autobuild.buildroot.org/results/3038e7c26df4b6bf422399f67fc55dad1cf7e638 |     
    i686     |         rdma-core-62.0         | NOK | https://autobuild.buildroot.org/results/926cb47708d0333b4486859293368184fd804943 |     
   mipsel    |         rtl_433-25.12          | NOK | https://autobuild.buildroot.org/results/da54b57f6d1bff253d5f65efca4d44614a55df49 |     
  aarch64    |         safeclib-3.9.1         | NOK | https://autobuild.buildroot.org/results/0277725ee4e929f91a1b47c3c52fa72a474ffc9a |     
    arc      |         uclibc-1.0.60          | NOK | https://autobuild.buildroot.org/results/a826e68132fd18628c85d22c087f9b2945dcfc8b |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/6fd79637df28285a2b76597bfa409e13e3fb5cdf |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/a69c83c4654942fa9dc7c2c793d3f8a4ad342374 |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/e436291420613d9c90343eb449c33cc541120bbf |     
  riscv64    |            unknown             | NOK | https://autobuild.buildroot.org/results/e1da2ac65b12c97d6244fd643f222a98d06ffcb0 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/f36e6d804380a9c32434adfd5dc4bffa1d31ba9c |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/ded70572b72aa33e02ed67bea7a007213e6d89f5 |     


Classification of failures by reason for 2026.11.x
--------------------------------------------------

             alsa-lib-1.2.16.1 | 1 
             dahdi-linux-3.3.0 | 1 
                   duma-2.5.21 | 1 
               madplay-0.15.2b | 1 
                   perl-5.42.3 | 1 
python-remi-2022.7.27-37-g1... | 1 


Detail of failures for 2026.11.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
powerpc64le  |       alsa-lib-1.2.16.1        | NOK | https://autobuild.buildroot.org/results/35908ad2a0e7920dd8428fe4b7691f306ce38fcc |     
  mips64el   |       dahdi-linux-3.3.0        | NOK | https://autobuild.buildroot.org/results/2fc1796a45292cee1ba24f68e62af010a9b29547 | ORPH
  mips64el   |          duma-2.5.21           | NOK | https://autobuild.buildroot.org/results/f2d0ff97e18bdfdd1882a60c861db7a2523dd00a | ORPH
powerpc64le  |        madplay-0.15.2b         | NOK | https://autobuild.buildroot.org/results/0a08ef6adb4be519fa051c134f06d864bea806f7 | ORPH
powerpc64le  |          perl-5.42.3           | NOK | https://autobuild.buildroot.org/results/a9481754697ea7bd98a1afa83d9024f3bd2270ce |     
    mips     | python-remi-2022.7.27-37-g1... | NOK | https://autobuild.buildroot.org/results/eb1c235f99b066cf86bfe7c7a5e3d14d4961c896 |     


Classification of failures by reason for 2026.08.x
--------------------------------------------------

                    ne10-1.2.1 | 1 
      passt-2025_06_11.0293c6f | 1 
                    sbctl-0.18 | 1 


Detail of failures for 2026.08.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
  aarch64    |           ne10-1.2.1           | NOK | https://autobuild.buildroot.org/results/b9e726fa95071d8719f71e8414224521e2fbe577 |     
    i686     |    passt-2025_06_11.0293c6f    | NOK | https://autobuild.buildroot.org/results/dc6900295a5847e3fd1a031d2aa07fdaa7b7e949 | ORPH
  mips64el   |           sbctl-0.18           | NOK | https://autobuild.buildroot.org/results/e3d7e6965d9704d0f6178c5131e0d2990b3e2949 | ORPH


Classification of failures by reason for 2025.02.x
--------------------------------------------------

             batman-adv-2024.4 | 1 
host-netsurf-buildsystem-75... | 1 
              host-rust-1.82.0 | 1 
                  iozone-3.508 | 1 
     libphidget-2.1.9.20190409 | 1 
                  pdmenu-1.3.6 | 1 
                   perl-5.40.5 | 1 
              tinyproxy-1.11.2 | 1 


Detail of failures for 2025.02.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
   arceb     |       batman-adv-2024.4        | NOK | https://autobuild.buildroot.org/results/ec7fccfe1ac23b3bc9ededcdc9ad1fd2c074476f |     
   x86_64    | host-netsurf-buildsystem-75... | NOK | https://autobuild.buildroot.org/results/c4212d9eebd75eaaea7727340d222e7e37b955e2 | ORPH
   x86_64    |        host-rust-1.82.0        | NOK | https://autobuild.buildroot.org/results/42a9e4a0e62d5ffb0f51097e2614310452c2eecc |     
   arceb     |          iozone-3.508          | NOK | https://autobuild.buildroot.org/results/55fc79711e4a5ab616feaf4dd69a3fa32fcbd473 |     
  aarch64    |   libphidget-2.1.9.20190409    | NOK | https://autobuild.buildroot.org/results/f3477108d3a13b2bbcd64a047d74ba57c220632d |     
    arm      |          pdmenu-1.3.6          | NOK | https://autobuild.buildroot.org/results/b112dfefcc9d0bc3acc2380c047f8f459339c956 |     
    arm      |          perl-5.40.5           | NOK | https://autobuild.buildroot.org/results/6d5888845f0fabf9bbad7737c92dcf2b41cb0f15 |     
   x86_64    |        tinyproxy-1.11.2        | NOK | https://autobuild.buildroot.org/results/4af751a0851fc9e64bea2d11a88a89ff6e8d8531 | ORPH



-- 
https://autobuild.buildroot.org
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
