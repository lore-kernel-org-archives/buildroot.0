Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93A78606A31D
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 04:34:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Kpxw9otm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G8HfyPrL
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6A383822EA;
	Fri, 18 Dec 2026 04:34:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o19GhtLQ6G_R; Fri, 18 Dec 2026 04:34:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B7B1F822E7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797568466;
	b=QGbKsQ55DmBm1D+J1z6Q+5R5Jt/G8S9GeM7FE/Ip+EH1/7uKIlm1ZjiE0qKJHRdfk7DQ
	 YL4C0MnRcAtDgxLAQKedCgw4ATTncwrdhrexhO0Qn1saz1MxYy6zSYY6JdcLrtxHo+RD4
	 r0LXkNhBw18CjtguDxngf3fuzGHxOuOlxVXQNsQuK2VbdX3J+JWAqXf3Ww3loDdkdJiWR
	 9vXj9Wgu+CimUrcq9Wim1w+7y3aBD4VeahGTxf5hS/KssNz952cMtY54IO9kQN1ZzFoXz
	 3Yj03G/As4kTOdv1L4xBdLImR9uvJIGuZU/xKe2yCR34ReyErQ5hSsmJTeNaiMNNwxw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797568466;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:MIME-Version:To:From:Date:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=41X+wfVhHscrDFODp8gB4FONEN6eDwNuHY9ohPCmrwQ=;
	b=BbcvjZAZggqyaJamGwtrPlXPie+8GncakLrng2hkmX2LGJFcA2cdWkPxGQokXdHDz80Y
	 2/Plz1GHk1EQ41GGkPFiXVFzun5KL1WdxZ2hRsFFN5m6wEEqnbnV+yoJUAw0p9fT9R/T/
	 COnBJX1cMOHSjS9iQ2OLIhVLfVZl6RMAYkGh3dlr8hfC+kMVfOUzuXoTXLOqa0qiF+DQf
	 BC1/6xaboEnPAP6NMa28PvlR6fSzj8XrUTKPF48gGd6kDvD1RoQH5kiTwd47M48ShBLiq
	 bIfCXVRcEB4QXVxI3u3vLhDxbK0GKUtbgZarMluowOO+gqHkC5M8ZLgPAPGaHE3jUvg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797568466;
	bh=41X+wfVhHscrDFODp8gB4FONEN6eDwNuHY9ohPCmrwQ=;
	h=To:From:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Kpxw9otmUdwh/eBaDlb9Qdtf4PDL8UbPRprNGNaIudaEOVse1b0bwRtcYgwh6irLX
	 37V2oVEv3J1my3IdhfQnDwCTc6EVNaiEFndfxfVBhO8R1Dg9WVBQeWbXeqwVTzW1oG
	 ac3odWSKGAN6UiyBtoyA9MTBhEXrBIBjew+aO7FjzOrH3daoaMxt2dXfRvN671dOA2
	 mW4yt3rVdOeADaUlNONgELjQvZ32r3uDE6XGrnY2fB0xy5JbbqvJdbrSLeaD6OEEtO
	 vLBk4dJo8TBaBYLfMnuCoAosExHPOo/CNiIMEZSWcLwx7GOeS+fXFmPsqj86Ks4DP/
	 1ETZtZvUQA95w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B7B1F822E7;
	Fri, 18 Dec 2026 04:34:26 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 50952F3
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 04:34:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 42E7A60B7C
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 04:34:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VTlY5j8x0E5Y for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 04:34:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 61F2260884
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::433"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com;
 envelope-from=buildroot.notifications@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=G8HfyPrL
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com
 [IPv6:2a00:1450:4864:20::433])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 61F2260884
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 04:34:22 +0000 (UTC)
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-4ed488691d9so180028f8f.1
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 20:34:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797568461; x=1798173261; darn=buildroot.org;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=oZkR9+HsZmpolx8aMEgxpNzCtRFiJeajlJ2o9Ugh3is=;
 b=G8HfyPrLu7bISdomkERzrFnIFC6MAEWOusKE1jWKgPibMoiqyott8iipN7GqjhmgFS
 E2SBlZ5l+napCSe+214jxkXG0BusUB1zyfMD4Ba85kpG2kvqe8k6vaPmwQkxRfdcHJLb
 IpBw76+mBo1IMCQjUfElmpcJ+16oNfbooOan2Ub9kjazI9G2coG8sNI6xmU7R0/mzQhh
 KXfjmzqeRBSmFG3KCtWFiNrJg09jqelJiPVXxU+VNSpUHHaqtwqr4vWmCIxLkfeer+nL
 ErQ7gJqegy4Cfg3X8fh2AaRp2n+fGZG8MVIQ5ZmEO6VJ7jmBFUwhmpsZu8k4hPRWD0pl
 FobA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797568461; x=1798173261;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=oZkR9+HsZmpolx8aMEgxpNzCtRFiJeajlJ2o9Ugh3is=;
 b=jvMeKqRgMyJy4MEsvI18oUXYiQdAYZ5eNL9BMGu8OWdL3PQ/b0LoakxEGdX1BP2O7o
 QR5h9abB/GQ8f7/QE3tN9F+3g+eIei57bfNT4lgY+iCAmFSzquvJ8hWUjitEZQ+b8yYU
 hJ8FsLnWxiJfqGQgAq2vUSNPWjBAfNOQCa57MyUA4yBZH90Q2Fs/pd0WcbhSh3JJGpED
 9Ubu9+avXMeiL77hpnde9sCrE5Av/PjfGbOAidw2WQKOu6xFwzC6I2rZKimYJp5tcjK5
 3sJ+YzUq+A5macfclToPkDCTlKXo47+XAvlGqLUql5FHm9XMPNLfT3QLId7Uk6CMAswK
 12AQ==
X-Gm-Message-State: AB4q+uGJY/Xj99shRWdheD126ccj3+VSbGCU96gSx0FC+qglcjJ6yMg1
 e2KlxjVXARZwg2ic2FyshuVZkRKDqF9lmd6MJ0c/lGcgK0CMfeob6Kx85Nr5hvwa
X-Gm-Gg: AZFdTZdPUAHohkFVIoN9c9Ah8WEuwi3qj5ITHQDex1fhLzuHGXleE+974R/vVPHZp1A
 EREkG4E5ljpeN+C8gjtMQ6eWSkNHTm7YbEoxqfv1G7NP1+yBvv2ieB1CD+BDcD/AzvT+nz37Hgs
 0dNCQt+XRVsoSFLjWpruZmObdogiz4fQzpkUthqXwiLrqYW01G6zJCtGkxogTzQ+5Ih4MdFnEkW
 ABsfPcCuWT6jo+SSqCCjXtXVPqUa6raKv1f6f0nSpMKa6TIONtdisWJr1CGa8qFtpfvJ934jhha
 TgkhtzuowgWOxIinudgzPuQaJRcMnNubwvq7L3jiacSSyimqa5dtULtBu2Dr0D8yLhDcfYAKmdm
 wxu4ioJ3GM8MiINnT69hPptCqTqEi0RQfVYmvpAh1LCFF9gOgQ4c9Rc/FYzfvZ37OZn/PPDOy6F
 CIOnvpnQTg1mth6mA/bJjpkOorxyGqsxXvvhwbCdWLzttIuWUQB4fDTqSwc5ZtdmMNJxC4FWH7T
 LtaYiA2XRXNFbiYvmBlPFbPeH+eY2Qa57QOrW5nyXelGgFtbVCUNjA/FUrHYRsPn2MFFhJr96YS
 M/uap5a5hsanxG2JmQInbpEG1O+MJhRH73o84U7mVny182+nULhQkQ==
X-Received: by 2002:a05:6000:2007:b0:4ed:9af6:658a with SMTP id
 ffacd0b85a97d-4ed9af666ebmr519478f8f.51.1797568461042; 
 Thu, 17 Dec 2026 20:34:21 -0800 (PST)
Received: from [138.201.205.61] ([2a01:4f8:173:1526::2])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89e60bsm16114352f8f.11.2026.12.17.20.34.20
 for <buildroot@buildroot.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 20:34:20 -0800 (PST)
Message-ID: <6b24b7cc.6be96c63.2c29a2.748c@mx.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
To: buildroot@buildroot.org
From: Buildroot Notifications <buildroot.notifications@gmail.com>
Date: Fri, 18 Dec 2026 04:34:20 -0000
Subject: [Buildroot] [autobuild.buildroot.org] Daily results for 2026-12-17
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

Autobuild statistics for 2026-12-17
===================================

      branch |  OK | NOK | TIM | TOT |
  2025.02.x  |  4  | 10  |  0  | 14  |
  2026.08.x  |  2  |  6  |  0  |  8  |
  2026.11.x  |  1  |  4  |  0  |  5  |
    master   | 20  | 72  |  0  | 92  |

Classification of failures by reason for master
-----------------------------------------------

       host-python-uswid-0.6.0 | 6 
            host-crudini-0.9.6 | 5 
   host-python-httplib2-0.32.1 | 4 
       host-python-pyusb-1.3.1 | 4 
                       unknown | 4 
                  chawan-0.5.2 | 3 
                     acl-2.4.0 | 2 
azmq-v1.0.3-54-g819b24035cf... | 2 
             libxmlsec1-1.3.13 | 2 
                 openmpi-4.1.8 | 2 
                bpftool-v7.5.0 | 1 
              containerd-2.3.7 | 1 
                 crudini-0.9.6 | 1 
            gdk-pixbuf-2.42.12 | 1 
glibc-2.44-92-gc7f65355ebd7... | 1 
hare-dbus-e9a89f8bc5ce783fa... | 1 
             host-libbpf-1.6.2 | 1 
            host-mfgtools-0.02 | 1 
                host-tcl-9.0.3 | 1 
 ibm-sw-tpm2-rev183-2026-08-26 | 1 
                   iotools-1.8 | 1 
libesmtp-v1.1.0-14-g335ee8d... | 1 
                libressl-4.3.4 | 1 
                  libva-2.24.1 | 1 
               linux-pam-1.7.4 | 1 
                   linux-tools | 1 
                   lmdb-0.9.35 | 1 
luvi-102-g9fa6c141abf24a5a7... | 1 
               madplay-0.15.2b | 1 
                moarvm-2024.12 | 1 
             parsec-tool-0.7.0 | 1 
                  pdmenu-1.3.6 | 1 
                 pixman-0.46.4 | 1 
               pulseaudio-17.0 | 1 
        python-asttokens-3.0.2 | 1 
        python-automat-25.4.16 | 1 
            python-avro-1.12.2 | 1 
           python-daemon-3.1.2 | 1 
        python-pymupdf-1.23.22 | 1 
                   qemu-11.1.3 | 1 
raw2rgbpnm-f28b903ca63b4c22... | 1 
     s6-portable-utils-2.3.0.4 | 1 
                safeclib-3.9.1 | 1 
                    sbctl-0.18 | 1 
             tailscale-1.106.4 | 1 
           uboot-tools-2026.07 | 1 
uclibc-ng-test-132c6134d691... | 1 
                 xenomai-3.2.5 | 1 


Detail of failures for master
-----------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
   x86_64    |           acl-2.4.0            | NOK | https://autobuild.buildroot.org/results/60044249bd0916e98bae3bfff80de13908c69915 |     
  aarch64    |           acl-2.4.0            | NOK | https://autobuild.buildroot.org/results/5b0bef0f81f33b1c5e391113b2e99d9a2bf789d8 |     
  mips64el   | azmq-v1.0.3-54-g819b24035cf... | NOK | https://autobuild.buildroot.org/results/83c209a8b4c9e3411e4382a80b4144ab0ce3e5ac |     
powerpc64le  | azmq-v1.0.3-54-g819b24035cf... | NOK | https://autobuild.buildroot.org/results/cde4a19b016ee461aadf27f1f70d3cb149fc0bf6 |     
   x86_64    |         bpftool-v7.5.0         | NOK | https://autobuild.buildroot.org/results/801aa32708617f8952fdeec1523388b6ff3c1a85 |     
 microblaze  |          chawan-0.5.2          | NOK | https://autobuild.buildroot.org/results/1656ce33b219154494603c43ac749370502db4a5 |     
  mips64el   |          chawan-0.5.2          | NOK | https://autobuild.buildroot.org/results/bf99bde62722415d10194ff09c3be646021dbc0e |     
  aarch64    |          chawan-0.5.2          | NOK | https://autobuild.buildroot.org/results/c6635db1b895a9135f9b70ea206a17a7658dafa5 |     
    i686     |        containerd-2.3.7        | NOK | https://autobuild.buildroot.org/results/97a7a992d36fa5f46c5859f4ec2692b99048dd23 |     
    i686     |         crudini-0.9.6          | NOK | https://autobuild.buildroot.org/results/fbec4ec4f2c4013dafb5abe51edab3e093af6200 |     
powerpc64le  |       gdk-pixbuf-2.42.12       | NOK | https://autobuild.buildroot.org/results/916066ca76c012c7af4605f60ae9f6f25212054e | ORPH
    hppa     | glibc-2.44-92-gc7f65355ebd7... | NOK | https://autobuild.buildroot.org/results/64e5ecae329489f49b4bb0d6f214e68f9c58d425 |     
   x86_64    | hare-dbus-e9a89f8bc5ce783fa... | NOK | https://autobuild.buildroot.org/results/002b50c680d7e07d7cadebc6b6dc1d3d25edf44e |     
    i686     |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/0e6e67c7383d649947b340905f91efb5624546c5 |     
    arm      |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/7d4e0a430b2c977a53cbc6b8bc767c5212a9b5df |     
  mips64el   |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/ff0324070919a55cb7a2dcf04f3282e8b50aea59 |     
   x86_64    |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/3e2932312f264b71a2aae30f9c73e569a1fff043 |     
   x86_64    |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/532995644e5fd755412eab80bdcf9532199e6f12 |     
   sparc     |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/5474759f404c061aace02633afc615de7fa826d4 |     
    arm      |       host-mfgtools-0.02       | NOK | https://autobuild.buildroot.org/results/4a0c9861c1cc48b1cd19ed90c59ec740ab4409bd |     
    i686     |  host-python-httplib2-0.32.1   | NOK | https://autobuild.buildroot.org/results/b628c1ac9ee37691a1e15494063ad6edd123cc3e |     
  aarch64    |  host-python-httplib2-0.32.1   | NOK | https://autobuild.buildroot.org/results/36e19e4ce3f0fdcdbaba347651a8db918c3d87c8 |     
    arm      |  host-python-httplib2-0.32.1   | NOK | https://autobuild.buildroot.org/results/e69c5ca3f95f1a81fd5e1c2389b89624fa399ea8 |     
   x86_64    |  host-python-httplib2-0.32.1   | NOK | https://autobuild.buildroot.org/results/76ca20db3fab60377808f4c575d3de88e8799b25 |     
  aarch64    |    host-python-pyusb-1.3.1     | NOK | https://autobuild.buildroot.org/results/1e56d1a8a01d8c3f697f5a0aa61dd2f0df91acc4 |     
  mips64el   |    host-python-pyusb-1.3.1     | NOK | https://autobuild.buildroot.org/results/014e8ba427c507cb71c17c674641209122edec97 |     
  mips64el   |    host-python-pyusb-1.3.1     | NOK | https://autobuild.buildroot.org/results/74ee2f32fedc5cfe8ed4e69e63702cb81df1f1a2 |     
  mips64el   |    host-python-pyusb-1.3.1     | NOK | https://autobuild.buildroot.org/results/d25a52cf97eab7a97ed430f72dda6ec15cd26f17 |     
   x86_64    |    host-python-uswid-0.6.0     | NOK | https://autobuild.buildroot.org/results/d30155c91b8e45718212261f5cbf09c85fa9a951 |     
   x86_64    |    host-python-uswid-0.6.0     | NOK | https://autobuild.buildroot.org/results/89908a8b7bf0552a92009c550b951c8cab866d03 |     
  aarch64    |    host-python-uswid-0.6.0     | NOK | https://autobuild.buildroot.org/results/e9f7da25e10e816b6708e81017ca77671d557df5 |     
   x86_64    |    host-python-uswid-0.6.0     | NOK | https://autobuild.buildroot.org/results/fd991b6716e8a4f58a85ccb89e7f566e7b33487a |     
  mips64el   |    host-python-uswid-0.6.0     | NOK | https://autobuild.buildroot.org/results/99438cc6531623c59a9e639f21c0fd8296e0ada5 |     
    i686     |    host-python-uswid-0.6.0     | NOK | https://autobuild.buildroot.org/results/001bf2c2646c482e37d13af4a0e9f4e5cbbfb0f4 |     
   s390x     |         host-tcl-9.0.3         | NOK | https://autobuild.buildroot.org/results/ac68cc2c6f75416b497904a15de58d6375e1ad48 | ORPH
powerpc64le  | ibm-sw-tpm2-rev183-2026-08-26  | NOK | https://autobuild.buildroot.org/results/0cbb6b88f1d146d7e46c7e8345ec5e5cb19bbf97 |     
powerpc64le  |          iotools-1.8           | NOK | https://autobuild.buildroot.org/results/711c509fd1b37be66cc1ce16c3cd930ab3164f0d |     
    i686     | libesmtp-v1.1.0-14-g335ee8d... | NOK | https://autobuild.buildroot.org/results/a6469477d5bf9ab906a3d898cfa708f4d917fa9f | ORPH
    arm      |         libressl-4.3.4         | NOK | https://autobuild.buildroot.org/results/ddc3d017a8a0ba1c1e90467165c61679fd4c3f9e | ORPH
  riscv64    |          libva-2.24.1          | NOK | https://autobuild.buildroot.org/results/d569aff5afd7b1caf521aa0555c7d7d48ddcd749 |     
   x86_64    |       libxmlsec1-1.3.13        | NOK | https://autobuild.buildroot.org/results/b637cad854cfaa60361ff3ce95ad36a548677609 |     
   x86_64    |       libxmlsec1-1.3.13        | NOK | https://autobuild.buildroot.org/results/6ba088502fde06da4575a8086e013592b9e6692b |     
powerpc64le  |        linux-pam-1.7.4         | NOK | https://autobuild.buildroot.org/results/2adb4c0e7c719aa050c520fdf004a2b536216605 | ORPH
  aarch64    |          linux-tools           | NOK | https://autobuild.buildroot.org/results/327aad3f3434bf99e51326cc777fb65fdad04f5c | ORPH
powerpc64le  |          lmdb-0.9.35           | NOK | https://autobuild.buildroot.org/results/412c57840040298d052f58b25d66af045be05fed | ORPH
   x86_64    | luvi-102-g9fa6c141abf24a5a7... | NOK | https://autobuild.buildroot.org/results/3df3ddf8cc82135ccc72e3882bb2e2ddc0b9eec2 | ORPH
powerpc64le  |        madplay-0.15.2b         | NOK | https://autobuild.buildroot.org/results/b863acdec5a0afa424e92f46845ac59fdc3e69aa | ORPH
    mips     |         moarvm-2024.12         | NOK | https://autobuild.buildroot.org/results/a8b244d6621fca32558e46a68e16048d7655dc2e |     
    arm      |         openmpi-4.1.8          | NOK | https://autobuild.buildroot.org/results/747cf3d243b3bd6e690d57da2c8e583940db03f4 |     
    i686     |         openmpi-4.1.8          | NOK | https://autobuild.buildroot.org/results/72cf0cd25184cf86b0bd66e0525851685951bc5c |     
    i686     |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/4c84be9a6d54d096cbdbce9043993782eeaa4500 |     
powerpc64le  |          pdmenu-1.3.6          | NOK | https://autobuild.buildroot.org/results/4798e9f309642e25f13e18d731c7ae9a3997ff8f |     
    arm      |         pixman-0.46.4          | NOK | https://autobuild.buildroot.org/results/ba26bf9de0b4f5c6c76f036b9e6a4b1140a9b1c9 | ORPH
   x86_64    |        pulseaudio-17.0         | NOK | https://autobuild.buildroot.org/results/3eb990c3c6e76278b8fb059622d8eaa6c3d4fc91 | ORPH
   s390x     |     python-asttokens-3.0.2     | NOK | https://autobuild.buildroot.org/results/958feab64e250db7012683d605bf9e04a8438c9f |     
powerpc64le  |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/54109608a48f3425c34e22e213603571a6bdc4a5 |     
    i686     |       python-avro-1.12.2       | NOK | https://autobuild.buildroot.org/results/f84795a84f3a3ae9cc9aafeab36522d1e4fa6f9a |     
powerpc64le  |      python-daemon-3.1.2       | NOK | https://autobuild.buildroot.org/results/85a798d64e856bb76c6350766e666b6e241fee1b |     
  aarch64    |     python-pymupdf-1.23.22     | NOK | https://autobuild.buildroot.org/results/912d36a26374de494646c86caa3f3cf54f473d7b |     
  aarch64    |          qemu-11.1.3           | NOK | https://autobuild.buildroot.org/results/ae1d154e78c48d604a40dfa908cea2ad7299c5d1 |     
   mips64    | raw2rgbpnm-f28b903ca63b4c22... | NOK | https://autobuild.buildroot.org/results/85115ca51ef4b5e84a6cbdcf466d9cbee0893f22 |     
   x86_64    |   s6-portable-utils-2.3.0.4    | NOK | https://autobuild.buildroot.org/results/39c76601673f11aae5bb38864dbe93436863009b |     
  aarch64    |         safeclib-3.9.1         | NOK | https://autobuild.buildroot.org/results/e53021827ce514d4df7f7cad6bd6d757db62e275 |     
  mips64el   |           sbctl-0.18           | NOK | https://autobuild.buildroot.org/results/c373189b487cd05b53af683cc0dea2ee9eee4ed0 | ORPH
    i686     |       tailscale-1.106.4        | NOK | https://autobuild.buildroot.org/results/e79cbeeb94cc5728579549eb48340e9bb3712fc3 |     
  mips64el   |      uboot-tools-2026.07       | NOK | https://autobuild.buildroot.org/results/35272eb87fbfa92197d8eb66958f89268a1b9e17 | ORPH
powerpc64le  | uclibc-ng-test-132c6134d691... | NOK | https://autobuild.buildroot.org/results/73392f81c0738344d85e25cbbd04ea47cd400306 |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/dc75ec1b6a3c3cb84da32f875690eda8d13096e2 |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/9265b3d5ee09146ef69de0970630b2decce02635 |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/7cffb1593398ed7eccfe2138c31469371321811b |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/0127ee2ae813d8db924b5088ec16b83fccc738b1 |     
    arm      |         xenomai-3.2.5          | NOK | https://autobuild.buildroot.org/results/74a20503c86833a17911e755cd0813eca806437d |     


Classification of failures by reason for 2026.11.x
--------------------------------------------------

               harfbuzz-15.0.0 | 1 
                    lua-ev-1.5 | 1 
                   qemu-11.0.0 | 1 
           uboot-tools-2026.07 | 1 


Detail of failures for 2026.11.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
  mips64el   |        harfbuzz-15.0.0         | NOK | https://autobuild.buildroot.org/results/ab620f6049bcedabd79df4ec85f95ce434c9ec27 |     
powerpc64le  |           lua-ev-1.5           | NOK | https://autobuild.buildroot.org/results/d56e41f98f58d747e5f9328f23f87471acd9b201 |     
powerpc64le  |          qemu-11.0.0           | NOK | https://autobuild.buildroot.org/results/6503adca45024efc0a24528a3a9c51a7c7cea0a3 |     
    arm      |      uboot-tools-2026.07       | NOK | https://autobuild.buildroot.org/results/599cdbbfb91afb7f20c6d55e006c0de0c7c9b48a | ORPH


Classification of failures by reason for 2026.08.x
--------------------------------------------------

              host-rust-1.97.1 | 2 
               tcf-agent-1.8.0 | 2 
               pulseaudio-17.0 | 1 
           xtables-addons-3.24 | 1 


Detail of failures for 2026.08.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
   x86_64    |        host-rust-1.97.1        | NOK | https://autobuild.buildroot.org/results/353c7ce268b2cc1a1e18a9a489b29cc06ef4e845 |     
   x86_64    |        host-rust-1.97.1        | NOK | https://autobuild.buildroot.org/results/b3bc9893381ce6dc98b88acf4d5e73cac1aa6bfd |     
    i686     |        pulseaudio-17.0         | NOK | https://autobuild.buildroot.org/results/ae7f9b9b762aa8ba73488ad0a00d3e4cf7ec93ba | ORPH
   x86_64    |        tcf-agent-1.8.0         | NOK | https://autobuild.buildroot.org/results/b24894835653c9a698b2a71bede88f61d074b34a |     
  aarch64    |        tcf-agent-1.8.0         | NOK | https://autobuild.buildroot.org/results/c73a74d002f9988029d96eebd0efd8e0c1483a99 |     
powerpc64le  |      xtables-addons-3.24       | NOK | https://autobuild.buildroot.org/results/16a2926144e15c12b9213e8dc199c0fa3b60737b | ORPH


Classification of failures by reason for 2025.02.x
--------------------------------------------------

               pcsc-lite-2.1.0 | 3 
 host-softether-4.30-9700-beta | 2 
               freetype-2.13.3 | 1 
                     nvme-1.12 | 1 
                   perl-5.40.5 | 1 
                  stunnel-5.80 | 1 
                       unknown | 1 


Detail of failures for 2025.02.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
powerpc64le  |        freetype-2.13.3         | NOK | https://autobuild.buildroot.org/results/e528a6b1987b4c9db070af492acf0c78eff9f21b |     
  aarch64    | host-softether-4.30-9700-beta  | NOK | https://autobuild.buildroot.org/results/592d39b8cd9b48fb21862c8f0aa9cc0258f177f5 |     
    arm      | host-softether-4.30-9700-beta  | NOK | https://autobuild.buildroot.org/results/a2b3970d85ecc47e5c9436c24726789eec8eeef8 |     
    arm      |           nvme-1.12            | NOK | https://autobuild.buildroot.org/results/d8a20803d5b7c9a78d717e0587325a3dc49fb8db | ORPH
powerpc64le  |        pcsc-lite-2.1.0         | NOK | https://autobuild.buildroot.org/results/4e2763a74700edb46c7cfa86ec998fb1b07c0430 | ORPH
   x86_64    |        pcsc-lite-2.1.0         | NOK | https://autobuild.buildroot.org/results/d6d91dc10975999d2a3295720141b43549acbe59 | ORPH
   arceb     |        pcsc-lite-2.1.0         | NOK | https://autobuild.buildroot.org/results/a6d9d9984fe6fa33acf934d9caafe4d5da3927ec | ORPH
   arceb     |          perl-5.40.5           | NOK | https://autobuild.buildroot.org/results/59d6d8d9c9f55d822afeaba2575899a8c1fd1be1 |     
  mips64el   |          stunnel-5.80          | NOK | https://autobuild.buildroot.org/results/3d8366ebdbe42b09f48cdf0cf58cd80c77333597 |     
  mips64el   |            unknown             | NOK | https://autobuild.buildroot.org/results/4defba4f62ec8517d057c5c6daff639a49d48a73 |     



-- 
https://autobuild.buildroot.org
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
